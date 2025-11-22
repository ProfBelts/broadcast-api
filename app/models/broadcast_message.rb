class BroadcastMessage < ApplicationRecord
  belongs_to :user
  has_many :broadcast_deliveries, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending sent failed] }

  enum :status, %w[pending sent failed], validate: true
end