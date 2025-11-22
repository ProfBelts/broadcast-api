class UpdateBroadcastDeliveriesForeignKey < ActiveRecord::Migration[8.1]
  def change
    # Only run this if broadcast_deliveries references broadcast_id
    rename_column :broadcast_deliveries, :broadcast_id, :broadcast_message_id
  end
end