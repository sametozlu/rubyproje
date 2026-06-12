class Document < ApplicationRecord
  belongs_to :employee
  belongs_to :uploaded_by, class_name: "User"

  has_one_attached :file

  enum :document_type, { contract: 0, identity: 1, certificate: 2, payroll: 3, other: 4 }, validate: true

  validates :title, presence: true
  validates :file, presence: true
end
