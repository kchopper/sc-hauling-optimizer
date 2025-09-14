class OptimizeJob < ApplicationJob
  queue_as :default

  def perform(upload_id, ship_id)
    upload = Upload.includes(missions: :mission_legs).find(upload_id)

    missions_payload = upload.missions.map do |m|
      {
        id: m.id,
        title: m.title,
        payout_auec: m.payout_auec,
        legs: m.mission_legs.map { |l| { id: l.id, sku: l.sku, scu: l.scu, pickup_location_id: l.pickup_location_id, dropoff_location_id: l.dropoff_location_id } }
      }
    end

    py_url = ENV.fetch("PY_API_URL") { raise "PY_API_URL not configured" }
    resp = Faraday.post(URI.join(py_url, "/optimize").to_s) do |req|
      req.headers["Content-Type"] = "application/json"
      req.body = { ship_id: ship_id, missions: missions_payload }.to_json
    end
    route = JSON.parse(resp.body)

    upload.create_route!(
      ship_id: route["ship_id"],
      total_time_sec: route["total_time_sec"],
      total_profit: route["total_profit"],
      profit_per_min: route["profit_per_min"],
      ordered_stops: route["ordered_stops"],
      compartments: route["compartments"]
    )

    upload.update!(status: :done)
  rescue => e
    Rails.logger.error("OptimizeJob failed: #{e.class} #{e.message}")
    raise
  end
end

