class CreateBroadcasts < ActiveRecord::Migration[8.1]
  def change
    create_table :broadcasts, id: :uuid do |t|
      t.string :title
      t.text :body
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :status

      t.timestamps
    end
  end
end
