module Api
  module V1
    class LeaveRequestsController < BaseController
      def index
        requests = if current_user.hr?
          LeaveRequest.all
        elsif current_employee
          current_employee.leave_requests
        else
          LeaveRequest.none
        end
        render_json requests.order(created_at: :desc).limit(50).map { |r| leave_json(r) }
      end

      def create
        return render_json({ error: "Profil bulunamadı" }, status: :unprocessable_entity) unless current_employee

        request = current_employee.leave_requests.build(leave_params)
        if request.save
          NotificationService.notify_leave_created(request)
          render_json leave_json(request), status: :created
        else
          render_json({ errors: request.errors.full_messages }, status: :unprocessable_entity)
        end
      end

      private

        def leave_params
          params.require(:leave_request).permit(:leave_type, :start_date, :end_date, :reason)
        end

        def leave_json(request)
          {
            id: request.id,
            employee: request.employee.full_name,
            type: request.leave_type,
            start_date: request.start_date,
            end_date: request.end_date,
            days: request.days_count,
            status: request.status
          }
        end
    end
  end
end
