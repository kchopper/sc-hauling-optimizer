class CreateLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :locations do |t|
      t.string :name
      t.string :system
      t.string :kind
      t.string :patch_version
      t.datetime :last_refreshed_at
      t.timestamps
    end
  end
end

