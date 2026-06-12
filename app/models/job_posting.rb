class JobPosting < ApplicationRecord
  belongs_to :company
  belongs_to :department, optional: true
  belongs_to :position, optional: true
  belongs_to :created_by, class_name: "User"
  has_many :job_applications, dependent: :destroy

  enum :status, { draft: 0, open: 1, closed: 2 }, validate: true

  validates :title, presence: true
end
