class OvertimeRecordsController < ApplicationController
  before_action :ensure_employee_profile!, only: %i[ new create ]
  before_action :set_record, only: %i[ approve reject ]

  def index
    @records = scoped_records.includes(employee: :user).order(work_date: :desc)
  end

  def new
    @record = current_employee.overtime_records.build(work_date: Date.current)
  end

  def create
    @record = current_employee.overtime_records.build(record_params)
    if @record.save
      redirect_to overtime_records_path, notice: "Fazla mesai kaydı oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def approve
    require_manager_or_hr!
    @record.update!(status: :approved)
    redirect_to overtime_records_path, notice: "Onaylandı."
  end

  def reject
    require_manager_or_hr!
    @record.update!(status: :rejected)
    redirect_to overtime_records_path, notice: "Reddedildi."
  end

  private

    def ensure_employee_profile!
      return if current_employee

      redirect_to root_path, alert: "Çalışan profiliniz bulunamadı."
    end

    def set_record
      @record = OvertimeRecord.find(params[:id])
    end

    def scoped_records
      if current_user.hr?
        OvertimeRecord.all
      elsif current_user.manager? && current_employee
        ids = current_employee.subordinates.pluck(:id) + [ current_employee.id ]
        OvertimeRecord.where(employee_id: ids)
      else
        current_employee&.overtime_records || OvertimeRecord.none
      end
    end

    def record_params
      params.require(:overtime_record).permit(:work_date, :hours, :reason)
    end
end
