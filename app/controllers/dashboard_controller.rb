class DashboardController < ApplicationController
  def index
    @employee_count = scoped_employees_base.active_employees.count
    @department_count = scoped_departments.count
    @pending_leaves = accessible_leave_requests.pending_review.count
    @recent_announcements = Announcement.published.pinned_first.limit(5)
    @recent_audit_logs = current_user.hr? ? AuditLog.includes(:user, :auditable).recent.limit(8) : []
    @remaining_leave = current_employee&.remaining_annual_leave
    @leave_chart = LeaveRequest.approved.group(:leave_type).count
      .transform_keys { |k| LeaveRequest.leave_types.key(k) }
    @attendance_chart = Attendance.group(:status).count
    @dept_chart = scoped_employees_base.active_employees.joins(:department).group("departments.name").count
  end

  private

    def accessible_leave_requests
      if current_user.hr?
        LeaveRequest.all
      elsif current_user.manager? && current_employee
        LeaveRequest.for_manager(current_employee)
      else
        current_employee&.leave_requests || LeaveRequest.none
      end
    end
end
