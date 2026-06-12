class EmployeeOnboardingTasksController < ApplicationController
  def update
    task = EmployeeOnboardingTask.find(params[:id])
    authorize_employee_access!(task.employee)
    task.complete!
    redirect_back fallback_location: profile_path, notice: "Görev tamamlandı."
  end
end
