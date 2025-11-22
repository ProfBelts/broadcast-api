class AddConstraintsToBroadcasts < ActiveRecord::Migration[8.1]
  def change
    # Add NOT NULL constraints
    change_column_null :broadcasts, :title, false
    change_column_null :broadcasts, :body, false
    change_column_null :broadcasts, :status, false

    # Add default value for status
    change_column_default :broadcasts, :status, "pending"

    # Add unique index for user_id + title
    add_index :broadcasts, [:user_id, :title], unique: true
  end
end
