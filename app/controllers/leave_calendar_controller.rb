class LeaveCalendarController < ApplicationController
  def index
    @date = parse_month(params[:month])
    @leaves = scoped_leaves.in_month(@date).includes(employee: :user)
    @calendar_weeks = build_calendar(@date, @leaves)
  end

  private

    def parse_month(value)
      return Date.current.beginning_of_month if value.blank?

      Date.strptime(value, "%Y-%m")
    rescue ArgumentError
      Date.current.beginning_of_month
    end

    def scoped_leaves
      requests = LeaveRequest.approved
      if current_user.hr?
        requests
      elsif current_user.manager? && current_employee
        ids = current_employee.subordinates.pluck(:id) + [ current_employee.id ]
        requests.where(employee_id: ids)
      elsif current_employee
        requests.where(employee: current_employee)
      else
        LeaveRequest.none
      end
    end

    def build_calendar(date, leaves)
      start_date = date.beginning_of_month.beginning_of_week(:monday)
      end_date = date.end_of_month.end_of_week(:monday)
      (start_date..end_date).to_a.each_slice(7).map do |week|
        week.map do |day|
          day_leaves = leaves.select { |l| day.between?(l.start_date, l.end_date) }
          { date: day, leaves: day_leaves, current_month: day.month == date.month }
        end
      end
    end
end
