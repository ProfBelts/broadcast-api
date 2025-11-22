class RenameBroadcastsToBroadcastMessages < ActiveRecord::Migration[8.1]
  def change
    rename_table :broadcasts, :broadcast_messages
  end
end