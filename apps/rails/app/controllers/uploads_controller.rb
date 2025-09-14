class UploadsController < ApplicationController
  def new
    @upload = Upload.new
  end

  def create
    # Expect params: cloudinary_public_id, cloudinary_url, duration_sec, patch_version
    @upload = Upload.create!(
      cloudinary_public_id: params[:cloudinary_public_id],
      cloudinary_url: params[:cloudinary_url],
      duration_sec: params[:duration_sec],
      patch_version: params[:patch_version],
      status: :processing
    )

    Video::ParseJob.perform_later(@upload.id)
    redirect_to @upload
  end

  def show
    @upload = Upload.includes(missions: :mission_legs, :route).find(params[:id])
  end

  def optimize
    @upload = Upload.find(params[:id])
    ship = Ship.find_by(id: params[:ship_id])
    OptimizeJob.perform_later(@upload.id, ship&.id)
    redirect_to @upload, notice: "Optimization enqueued"
  end
end
