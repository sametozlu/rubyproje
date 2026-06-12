class AnalyticsController < ApplicationController
  before_action :require_hr!

  def index
    @employees = scoped_employees_base.active_employees
    @total_employees = @employees.count
    @avg_tenure = @employees.average("julianday('now') - julianday(hire_date)")&.to_f&./(365.25)&.round(1) || 0
    @turnover_count = scoped_employees_base.inactive.count
    @dept_distribution = @employees.joins(:department).group("departments.name").count
    @leave_by_type = LeaveRequest.approved.group(:leave_type).count.transform_keys { |k| LeaveRequest.leave_types.key(k) }
    @attendance_by_status = Attendance.group(:status).count
    @payroll_avg = PayrollSummary.where(year: Date.current.year).average(:net_salary)&.round(2)
    @headcount_by_month = (1..12).map do |m|
      [ m, @employees.where("hire_date <= ?", Date.new(Date.current.year, m, -1)).count ]
    end
  end
end
