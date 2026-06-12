class Position < ApplicationRecord
  belongs_to :department
  has_many :employees, dependent: :nullify

  validates :title, presence: true, uniqueness: { scope: :department_id }
end
