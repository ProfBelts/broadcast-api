class BroadcastMessage < ApplicationRecord
  belongs_to :user
  has_many :broadcast_deliveries, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending sent failed] }

  # Add convenience methods if you want
  def pending?
    status == "pending"
  end

  def sent?
    status == "sent"
  end

  def failed?
    status == "failed"
  end
end