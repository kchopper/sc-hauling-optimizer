class CreateShips < ActiveRecord::Migration[8.0]
  def change
    create_table :ships do |t|
      t.string :name
      t.integer :scu
      t.jsonb :cargo_grid, default: {}
      t.jsonb :access_points, default: []
      t.string :patch_version
      t.datetime :last_refreshed_at
      t.timestamps
    end
  end
end

