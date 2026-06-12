class AttendancesController < ApplicationController
  before_action :require_manager_or_hr!, only: %i[ new create edit update destroy ]
  before_action :set_attendance, only: %i[ show edit update destroy ]
  before_action :authorize_attendance_access!, only: %i[ show ]

  def index
    @attendances = scoped_attendances.includes(employee: :user).order(work_date: :desc)
    @attendances = @attendances.where(work_date: filter_date) if filter_date
  end

  def show
  end

  def new
    @attendance = Attendance.new(work_date: Date.current)
    load_form_collections
  end

  def create
    @attendance = Attendance.new(attendance_params)

    if @attendance.save
      audit!("attendance.created", auditable: @attendance)
      redirect_to attendances_path, notice: "Devamsızlık kaydı eklendi."
    else
      load_form_collections
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    load_form_collections
  end

  def update
    if @attendance.update(attendance_params)
      audit!("attendance.updated", auditable: @attendance)
      redirect_to @attendance, notice: "Devamsızlık kaydı güncellendi."
    else
      load_form_collections
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @attendance.destroy!
    audit!("attendance.deleted", auditable: @attendance)
    redirect_to attendances_path, notice: "Kayıt silindi."
  end

  private

    def set_attendance
      @attendance = Attendance.find(params[:id])
    end

    def authorize_attendance_access!
      authorize_employee_access!(@attendance.employee)
    end

    def scoped_attendances
      if current_user.hr?
        Attendance.all
      elsif current_user.manager? && current_employee
        employee_ids = current_employee.subordinates.pluck(:id) + [ current_employee.id ]
        Attendance.where(employee_id: employee_ids)
      else
        current_employee&.attendances || Attendance.none
      end
    end

    def filter_date
      return unless params[:month].present? && params[:year].present?

      Date.new(params[:year].to_i, params[:month].to_i, 1)..Date.new(params[:year].to_i, params[:month].to_i, -1)
    rescue ArgumentError
      nil
    end

    def load_form_collections
      @employees = if current_user.hr?
        Employee.active_employees.includes(:user).order(:employee_number)
      else
        current_employee.subordinates.active_employees.includes(:user)
      end
    end

    def attendance_params
      params.require(:attendance).permit(:employee_id, :work_date, :check_in, :check_out, :status, :notes)
    end
end
