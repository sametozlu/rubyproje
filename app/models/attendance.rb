class Attendance < ApplicationRecord
  belongs_to :employee

  enum :status, { present: 0, absent: 1, late: 2, remote: 3, half_day: 4 }, validate: true

  validates :work_date, presence: true, uniqueness: { scope: :employee_id }
end
