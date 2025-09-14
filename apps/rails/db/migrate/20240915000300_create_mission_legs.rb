class CreateMissionLegs < ActiveRecord::Migration[8.0]
  def change
    create_table :mission_legs do |t|
      t.references :mission, foreign_key: true, null: false
      t.string :sku
      t.integer :scu, null: false, default: 0
      t.string :pickup_location_id
      t.string :dropoff_location_id
      t.integer :sequence_hint
      t.float :confidence
      t.timestamps
    end
  end
end

