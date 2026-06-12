class LeaveRequestsController < ApplicationController
  before_action :ensure_employee_profile!, only: %i[ new create ]
  before_action :set_leave_request, only: %i[ show approve reject cancel ]
  before_action :authorize_leave_access!, only: %i[ show cancel ]
  before_action :authorize_leave_review!, only: %i[ approve reject ]

  def index
    @leave_requests = scoped_leave_requests.includes(employee: :user).order(created_at: :desc)
  end

  def show
  end

  def new
    @leave_request = current_employee.leave_requests.build(start_date: Date.current, end_date: Date.current)
  end

  def create
    @leave_request = current_employee.leave_requests.build(leave_request_params)

    if @leave_request.save
      audit!("leave_request.created", auditable: @leave_request)
      NotificationService.notify_leave_created(@leave_request)
      if (manager_user = @leave_request.employee.manager&.user)
        LeaveRequestMailer.created(@leave_request, manager_user).deliver_later
      end
      redirect_to @leave_request, notice: "İzin talebi oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def approve
    @leave_request.approve!(reviewer: current_user, note: params[:review_note])
    audit!("leave_request.approved", auditable: @leave_request)
    NotificationService.notify_leave_reviewed(@leave_request)
    LeaveRequestMailer.reviewed(@leave_request).deliver_later
    redirect_to @leave_request, notice: "İzin talebi onaylandı."
  end

  def reject
    @leave_request.reject!(reviewer: current_user, note: params[:review_note])
    audit!("leave_request.rejected", auditable: @leave_request)
    NotificationService.notify_leave_reviewed(@leave_request)
    LeaveRequestMailer.reviewed(@leave_request).deliver_later
    redirect_to @leave_request, notice: "İzin talebi reddedildi."
  end

  def cancel
    unless @leave_request.pending?
      redirect_to @leave_request, alert: "Sadece bekleyen talepler iptal edilebilir."
      return
    end

    @leave_request.update!(status: :cancelled)
    audit!("leave_request.cancelled", auditable: @leave_request)
    redirect_to leave_requests_path, notice: "İzin talebi iptal edildi."
  end

  private

    def ensure_employee_profile!
      return if current_employee

      redirect_to root_path, alert: "Çalışan profiliniz bulunamadı."
    end

    def set_leave_request
      @leave_request = LeaveRequest.find(params[:id])
    end

    def leave_request_params
      params.require(:leave_request).permit(:leave_type, :start_date, :end_date, :reason)
    end

    def scoped_leave_requests
      if current_user.hr?
        LeaveRequest.all
      elsif current_user.manager? && current_employee
        LeaveRequest.for_manager(current_employee).or(LeaveRequest.where(employee: current_employee))
      else
        current_employee&.leave_requests || LeaveRequest.none
      end
    end

    def authorize_leave_access!
      authorize_employee_access!(@leave_request.employee)
    end

    def authorize_leave_review!
      employee = @leave_request.employee
      return if current_user.hr?
      return if current_user.manager? && manages_employee?(employee)

      raise Authorization::NotAuthorizedError
    end
end
