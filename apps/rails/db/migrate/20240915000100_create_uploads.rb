class CreateUploads < ActiveRecord::Migration[8.0]
  def change
    create_table :uploads do |t|
      t.references :user, foreign_key: true, null: true
      t.string :status, default: "processing", null: false
      t.string :cloudinary_public_id
      t.string :cloudinary_url
      t.integer :duration_sec
      t.string :patch_version
      t.timestamps
    end
  end
end

