class DeviceToken < ApplicationRecord
  belongs_to :user

  has_many :broadcast_deliveries


end
