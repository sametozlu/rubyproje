class ReportsController < ApplicationController
  before_action :require_hr!

  def index
    @year = (params[:year] || Date.current.year).to_i
    @month = (params[:month] || Date.current.month).to_i
    @employees = Employee.active_employees.includes(:department, :user)
    @leave_stats = LeaveRequest.where(status: :approved)
                               .where("start_date <= ? AND end_date >= ?", Date.new(@year, @month, -1), Date.new(@year, @month, 1))
                               .group(:leave_type).count
    @attendance_stats = Attendance.where(work_date: Date.new(@year, @month, 1)..Date.new(@year, @month, -1))
                                  .group(:status).count
    @payroll_total = PayrollSummary.for_period(@year, @month).sum(:net_salary)
  end

  def export
    @year = params[:year].to_i
    @month = params[:month].to_i
    @payrolls = PayrollSummary.for_period(@year, @month).includes(employee: :user)

    respond_to do |format|
      format.csv do
        send_data generate_payroll_csv(@payrolls),
                  filename: "bordro_raporu_#{@year}_#{@month}.csv",
                  type: "text/csv; charset=utf-8"
      end
      format.html { render layout: "print" }
    end
  end

  private

    def generate_payroll_csv(payrolls)
      require "csv"
      CSV.generate(headers: true, encoding: "UTF-8") do |csv|
        csv << [ "Çalışan", "Departman", "Brüt", "Vergi", "SGK", "Diğer", "Net" ]
        payrolls.each do |payroll|
          csv << [
            payroll.employee.full_name,
            payroll.employee.department&.name,
            payroll.gross_salary,
            payroll.tax_deduction,
            payroll.insurance_deduction,
            payroll.other_deduction,
            payroll.net_salary
          ]
        end
      end
    end
end
