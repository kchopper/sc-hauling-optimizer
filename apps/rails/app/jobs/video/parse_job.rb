module Video
  class ParseJob < ApplicationJob
    queue_as :default

    def perform(upload_id)
      upload = Upload.find(upload_id)

      py_url = ENV.fetch("PY_API_URL") { raise "PY_API_URL not configured" }
      resp = Faraday.post(URI.join(py_url, "/parse_video").to_s) do |req|
        req.headers["Content-Type"] = "application/json"
        req.body = { cloudinary_url: upload.cloudinary_url, patch: upload.patch_version }.to_json
      end
      data = JSON.parse(resp.body)
      missions = data["missions"] || []

      ApplicationRecord.transaction do
        missions.each do |m|
          mission = upload.missions.create!(
            title: m["title"],
            payout_auec: m["payout_auec"],
            expires_at: m["expires_at"],
            confidence: m["confidence"]
          )
          (m["legs"] || []).each do |l|
            mission.mission_legs.create!(
              sku: l["sku"],
              scu: l["scu"],
              pickup_location_id: l["pickup_location_id"],
              dropoff_location_id: l["dropoff_location_id"],
              sequence_hint: l["sequence_hint"],
              confidence: l["confidence"]
            )
          end
        end
        upload.update!(status: :needs_review)
      end
    rescue => e
      upload.update!(status: :failed) if upload
      Rails.logger.error("ParseJob failed: #{e.class} #{e.message}")
      raise
    end
  end
end

