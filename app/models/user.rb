class User < ApplicationRecord
    has_secure_password

    has_many :broadcast_messages
    has_many :device_tokens

end
