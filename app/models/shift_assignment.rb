class ShiftAssignment < ApplicationRecord
  belongs_to :employee
  belongs_to :shift

  validates :work_date, presence: true, uniqueness: { scope: :employee_id }
end
