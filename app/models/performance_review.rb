class PerformanceReview < ApplicationRecord
  belongs_to :employee
  belongs_to :reviewer, class_name: "User"

  enum :status, { draft: 0, submitted: 1, completed: 2 }, validate: true

  validates :year, :score, presence: true
  validates :score, inclusion: { in: 1..5 }
end
