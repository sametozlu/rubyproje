class Shift < ApplicationRecord
  belongs_to :company
  has_many :shift_assignments, dependent: :destroy

  validates :name, :start_time, :end_time, presence: true
end
