class CreateDeviceTokens < ActiveRecord::Migration[8.1]
  def change
    create_table :device_tokens, id: :uuid do |t|
      t.string :token
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :platform

      t.timestamps
    end
  end
end
