class Employee < ApplicationRecord
  belongs_to :user
  accepts_nested_attributes_for :user
  belongs_to :department, optional: true
  belongs_to :position, optional: true
  belongs_to :manager, class_name: "Employee", optional: true

  has_many :subordinates, class_name: "Employee", foreign_key: :manager_id, dependent: :nullify
  has_many :leave_requests, dependent: :destroy
  has_many :attendances, dependent: :destroy
  has_many :documents, dependent: :destroy
  has_many :payroll_summaries, dependent: :destroy
  has_many :performance_reviews, dependent: :destroy
  has_many :employee_onboarding_tasks, dependent: :destroy
  has_many :shift_assignments, dependent: :destroy
  has_many :overtime_records, dependent: :destroy
  has_many :profile_change_requests, dependent: :destroy
  has_one :managed_department, class_name: "Department", foreign_key: :manager_id, dependent: :nullify

  enum :status, { active: 0, inactive: 1, on_leave: 2 }, validate: true

  validates :employee_number, presence: true, uniqueness: true
  validates :hire_date, presence: true
  validates :annual_leave_allowance, numericality: { greater_than_or_equal_to: 0 }
  validates :salary, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  delegate :full_name, :email_address, :role, :company, to: :user

  scope :active_employees, -> { where(status: :active) }
  scope :for_company, ->(company) { joins(:user).where(users: { company_id: company.id }) }

  def self.generate_employee_number
    "EMP#{Time.current.strftime('%Y%m')}#{format('%04d', (maximum(:id) || 0) + 1)}"
  end

  def annual_leave_used(year = Date.current.year)
    year_start = Date.new(year, 1, 1)
    year_end = Date.new(year, 12, 31)
    leave_requests.approved.annual
      .where("start_date <= ? AND end_date >= ?", year_end, year_start)
      .sum(:days_count)
  end

  def remaining_annual_leave(year = Date.current.year)
    annual_leave_allowance - annual_leave_used(year)
  end

  def tenure_years
    ((Date.current - hire_date).to_i / 365.25).floor
  end

  def onboarding_progress
    tasks = employee_onboarding_tasks
    return 100 if tasks.empty?

    (tasks.where(status: :completed).count * 100.0 / tasks.count).round
  end
end
