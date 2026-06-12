class EmployeesController < ApplicationController
  before_action :require_manager_or_hr!, only: %i[ index new create edit update destroy ]
  before_action :set_employee, only: %i[ show edit update destroy ]
  before_action :authorize_employee_show!, only: %i[ show ]

  def index
    @employees = scoped_employees.includes(:user, :department, :position, :manager).order(:employee_number)
  end

  def show
  end

  def new
    @employee = Employee.new(hire_date: Date.current)
    @employee.build_user
    load_form_collections
  end

  def create
    @employee = Employee.new(employee_params)
    @employee.employee_number ||= Employee.generate_employee_number

    if @employee.save
      audit!("employee.created", auditable: @employee)
      redirect_to @employee, notice: "Çalışan kaydı oluşturuldu."
    else
      load_form_collections
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize_employee_access!(@employee)
    load_form_collections
  end

  def update
    authorize_employee_access!(@employee)

    if @employee.update(employee_params)
      audit!("employee.updated", auditable: @employee)
      redirect_to @employee, notice: "Çalışan kaydı güncellendi."
    else
      load_form_collections
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    require_hr!
    @employee.destroy!
    audit!("employee.deleted", metadata: { employee_number: @employee.employee_number })
    redirect_to employees_path, notice: "Çalışan kaydı silindi."
  end

  private

    def set_employee
      @employee = Employee.find(params[:id])
    end

    def authorize_employee_show!
      authorize_employee_access!(@employee)
    end

    def scoped_employees
      if current_user.hr?
        Employee.all
      elsif current_user.manager? && current_employee
        Employee.where(manager_id: current_employee.id).or(Employee.where(id: current_employee.id))
      else
        Employee.none
      end
    end

    def load_form_collections
      @departments = Department.order(:name)
      @positions = Position.includes(:department).order(:title)
      @managers = Employee.active_employees.includes(:user).order("users.first_name")
    end

    def employee_params
      permitted = params.require(:employee).permit(
        :employee_number, :department_id, :position_id, :manager_id,
        :hire_date, :phone, :salary, :status,
        user_attributes: [ :id, :first_name, :last_name, :email_address, :role, :password, :password_confirmation ]
      )

      if permitted.dig(:user_attributes, :password).blank?
        permitted[:user_attributes]&.delete(:password)
        permitted[:user_attributes]&.delete(:password_confirmation)
      end

      permitted
    end
end
