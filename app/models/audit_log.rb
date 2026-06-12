class AuditLog < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :auditable, polymorphic: true, optional: true

  validates :action, presence: true

  scope :recent, -> { order(created_at: :desc) }

  def self.record!(user:, action:, auditable: nil, metadata: {}, ip_address: nil)
    create!(
      user: user,
      action: action,
      auditable: auditable,
      metadata: metadata,
      ip_address: ip_address
    )
  end
end
