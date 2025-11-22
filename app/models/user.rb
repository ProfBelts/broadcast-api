class User < ApplicationRecord
    has_secure_password

    has_many :broadcasts
    has_many :device_tokens

end
