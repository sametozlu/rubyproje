class LeaveRequest < ApplicationRecord
  belongs_to :employee
  belongs_to :reviewer, class_name: "User", optional: true

  enum :leave_type, { annual: 0, sick: 1, unpaid: 2, other: 3 }, validate: true
  enum :status, { pending: 0, approved: 1, rejected: 2, cancelled: 3 }, validate: true

  validates :start_date, :end_date, :days_count, presence: true
  validates :days_count, numericality: { greater_than: 0 }
  validate :end_date_after_start_date
  validate :sufficient_annual_leave, on: :create

  before_validation :calculate_days_count

  scope :pending_review, -> { where(status: :pending) }
  scope :approved, -> { where(status: :approved) }
  scope :in_month, ->(date) { where("start_date <= ? AND end_date >= ?", date.end_of_month, date.beginning_of_month) }
  scope :for_manager, ->(employee) { joins(:employee).where(employees: { manager_id: employee.id }) }

  def approve!(reviewer:, note: nil)
    update!(status: :approved, reviewer: reviewer, reviewed_at: Time.current, review_note: note)
  end

  def reject!(reviewer:, note:)
    update!(status: :rejected, reviewer: reviewer, reviewed_at: Time.current, review_note: note)
  end

  private

    def calculate_days_count
      return unless start_date && end_date

      self.days_count = (end_date - start_date).to_i + 1
    end

    def end_date_after_start_date
      return if end_date.blank? || start_date.blank?
      return if end_date >= start_date

      errors.add(:end_date, "bitiş tarihi başlangıçtan önce olamaz")
    end

    def sufficient_annual_leave
      return unless annual? && employee && days_count

      remaining = employee.remaining_annual_leave(start_date.year)
      return if days_count <= remaining

      errors.add(:base, "Kalan yıllık izin hakkınız (#{remaining} gün) yetersiz")
    end
end
