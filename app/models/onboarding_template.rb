class OnboardingTemplate < ApplicationRecord
  belongs_to :company
  has_many :onboarding_tasks, -> { order(:position) }, dependent: :destroy

  validates :name, presence: true
end
