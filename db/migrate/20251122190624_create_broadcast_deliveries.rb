class CreateBroadcastDeliveries < ActiveRecord::Migration[8.1]
  def change
    create_table :broadcast_deliveries, id: :uuid do |t|
      t.references :broadcast, null: false, foreign_key: true, type: :uuid
      t.references :device_token, null: false, foreign_key: true, type: :uuid
      t.string :status

      t.timestamps
    end
  end
end
