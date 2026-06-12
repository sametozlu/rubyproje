class EmployeeOnboardingTask < ApplicationRecord
  belongs_to :employee
  belongs_to :onboarding_task

  enum :status, { pending: 0, completed: 1 }, validate: true

  def complete!
    update!(status: :completed, completed_at: Time.current)
  end
end
