class CreateRoutes < ActiveRecord::Migration[8.0]
  def change
    create_table :routes do |t|
      t.references :upload, foreign_key: true, null: false
      t.string :ship_id
      t.integer :total_time_sec
      t.integer :total_profit
      t.float :profit_per_min
      t.jsonb :ordered_stops, default: []
      t.jsonb :compartments, default: {}
      t.timestamps
    end
  end
end

