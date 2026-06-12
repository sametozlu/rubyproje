class User < ApplicationRecord
  has_secure_password
  belongs_to :company, optional: true
  has_many :sessions, dependent: :destroy
  has_one :employee, dependent: :destroy
  has_many :notifications, dependent: :destroy
  has_many :authored_announcements, class_name: "Announcement", foreign_key: :author_id, dependent: :destroy
  has_many :uploaded_documents, class_name: "Document", foreign_key: :uploaded_by_id, dependent: :nullify
  has_many :reviewed_leave_requests, class_name: "LeaveRequest", foreign_key: :reviewer_id, dependent: :nullify
  has_many :audit_logs, dependent: :nullify

  enum :role, { hr: 0, manager: 1, employee: 2 }, validate: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :first_name, :last_name, presence: true
  validates :email_address, presence: true, uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP }

  def full_name
    "#{first_name} #{last_name}"
  end

  def hr?
    role == "hr"
  end

  def manager?
    role == "manager"
  end

  def employee_role?
    role == "employee"
  end
end
