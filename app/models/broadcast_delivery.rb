class BroadcastDelivery < ApplicationRecord
  belongs_to :broadcast
  belongs_to :device_token
end
