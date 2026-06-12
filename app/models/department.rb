class Department < ApplicationRecord
  belongs_to :company, optional: true
  belongs_to :manager, class_name: "Employee", optional: true
  has_many :positions, dependent: :destroy
  has_many :employees, dependent: :nullify

  validates :name, presence: true, uniqueness: { scope: :company_id }
end
