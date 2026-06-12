class ProfileChangeRequest < ApplicationRecord
  belongs_to :employee
  belongs_to :reviewer, class_name: "User", optional: true

  enum :status, { pending: 0, approved: 1, rejected: 2 }, validate: true

  FIELD_LABELS = {
    "phone" => "Telefon",
    "address" => "Adres",
    "city" => "Şehir",
    "emergency_contact_name" => "Acil Durum Kişisi",
    "emergency_contact_phone" => "Acil Durum Telefonu"
  }.freeze

  scope :pending, -> { where(status: :pending) }

  validates :field_name, :new_value, presence: true

  def field_label
    FIELD_LABELS.fetch(field_name, field_name.humanize)
  end

  def approve!(reviewer:)
    employee.update!(field_name => new_value)
    update!(status: :approved, reviewer: reviewer, reviewed_at: Time.current)
  end

  def reject!(reviewer:)
    update!(status: :rejected, reviewer: reviewer, reviewed_at: Time.current)
  end
end
