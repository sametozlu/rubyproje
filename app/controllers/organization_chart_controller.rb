class OrganizationChartController < ApplicationController
  def index
    @departments = scoped_departments.includes(manager: :user, employees: :user)
    @roots = scoped_employees_base.active_employees.where(manager_id: nil).includes(:user, :subordinates)
  end
end
