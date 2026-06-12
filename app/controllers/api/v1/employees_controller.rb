module Api
  module V1
    class EmployeesController < BaseController
      before_action :require_manager_or_hr!

      def index
        employees = scoped_employees_base.active_employees.includes(:user, :department)
        render_json employees.map { |e| employee_json(e) }
      end

      def show
        employee = scoped_employees_base.find(params[:id])
        render_json employee_json(employee, detail: true)
      end

      private

        def employee_json(employee, detail: false)
          data = {
            id: employee.id,
            name: employee.full_name,
            email: employee.email_address,
            department: employee.department&.name,
            role: employee.role,
            remaining_leave: employee.remaining_annual_leave
          }
          data.merge!(phone: employee.phone, hire_date: employee.hire_date) if detail
          data
        end
    end
  end
end
