class CreateMissions < ActiveRecord::Migration[8.0]
  def change
    create_table :missions do |t|
      t.references :upload, foreign_key: true, null: false
      t.string :title
      t.integer :payout_auec
      t.datetime :expires_at
      t.float :confidence
      t.string :label_color
      t.timestamps
    end
  end
end

