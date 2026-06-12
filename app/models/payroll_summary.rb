class PayrollSummary < ApplicationRecord
  belongs_to :employee

  validates :year, :month, :gross_salary, :net_salary, presence: true
  validates :month, inclusion: { in: 1..12 }
  validates :employee_id, uniqueness: { scope: [ :year, :month ] }

  before_validation :calculate_net_salary

  scope :for_period, ->(year, month) { where(year: year, month: month) }

  def period_label
    "#{month}/#{year}"
  end

  private

    def calculate_net_salary
      return if gross_salary.blank?

      deductions = tax_deduction.to_d + insurance_deduction.to_d + other_deduction.to_d
      self.net_salary = gross_salary - deductions
    end
end
