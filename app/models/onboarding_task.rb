class OnboardingTask < ApplicationRecord
  belongs_to :onboarding_template
  has_many :employee_onboarding_tasks, dependent: :destroy

  validates :title, presence: true
end
