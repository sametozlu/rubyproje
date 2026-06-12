class PayrollSummariesController < ApplicationController
  before_action :require_hr!, except: %i[ index show ]
  before_action :set_payroll_summary, only: %i[ show edit update destroy ]
  before_action :authorize_payroll_access!, only: %i[ show ]

  def index
    @payroll_summaries = scoped_payroll_summaries.includes(employee: :user).order(year: :desc, month: :desc)
  end

  def show
  end

  def new
    @payroll_summary = PayrollSummary.new(year: Date.current.year, month: Date.current.month)
    @employees = Employee.active_employees.includes(:user)
  end

  def create
    @payroll_summary = PayrollSummary.new(payroll_summary_params)

    if @payroll_summary.save
      audit!("payroll.created", auditable: @payroll_summary)
      redirect_to @payroll_summary, notice: "Bordro özeti oluşturuldu."
    else
      @employees = Employee.active_employees.includes(:user)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @employees = Employee.active_employees.includes(:user)
  end

  def update
    if @payroll_summary.update(payroll_summary_params)
      audit!("payroll.updated", auditable: @payroll_summary)
      redirect_to @payroll_summary, notice: "Bordro özeti güncellendi."
    else
      @employees = Employee.active_employees.includes(:user)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @payroll_summary.destroy!
    audit!("payroll.deleted", auditable: @payroll_summary)
    redirect_to payroll_summaries_path, notice: "Bordro özeti silindi."
  end

  private

    def set_payroll_summary
      @payroll_summary = PayrollSummary.find(params[:id])
    end

    def authorize_payroll_access!
      authorize_employee_access!(@payroll_summary.employee)
    end

    def scoped_payroll_summaries
      if current_user.hr?
        PayrollSummary.all
      else
        current_employee&.payroll_summaries || PayrollSummary.none
      end
    end

    def payroll_summary_params
      params.require(:payroll_summary).permit(
        :employee_id, :year, :month, :gross_salary,
        :tax_deduction, :insurance_deduction, :other_deduction, :notes
      )
    end
end
