class JobApplication < ApplicationRecord
  belongs_to :job_posting

  enum :status, { applied: 0, interview: 1, offer: 2, hired: 3, rejected: 4 }, validate: true

  validates :full_name, :email, presence: true
end
