class OvertimeRecord < ApplicationRecord
  belongs_to :employee

  enum :status, { pending: 0, approved: 1, rejected: 2 }, validate: true

  validates :work_date, :hours, presence: true
  validates :hours, numericality: { greater_than: 0 }
end
