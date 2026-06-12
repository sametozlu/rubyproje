class DepartmentsController < ApplicationController
  before_action :require_hr!
  before_action :set_department, only: %i[ show edit update destroy ]

  def index
    @departments = Department.includes(:manager, :employees).order(:name)
  end

  def show
  end

  def new
    @department = Department.new
    @managers = Employee.active_employees.includes(:user).order("users.first_name")
  end

  def create
    @department = Department.new(department_params)

    if @department.save
      audit!("department.created", auditable: @department)
      redirect_to @department, notice: "Departman oluşturuldu."
    else
      @managers = Employee.active_employees.includes(:user).order("users.first_name")
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @managers = Employee.active_employees.includes(:user).order("users.first_name")
  end

  def update
    if @department.update(department_params)
      audit!("department.updated", auditable: @department)
      redirect_to @department, notice: "Departman güncellendi."
    else
      @managers = Employee.active_employees.includes(:user).order("users.first_name")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @department.destroy!
    audit!("department.deleted", metadata: { name: @department.name })
    redirect_to departments_path, notice: "Departman silindi."
  end

  private

    def set_department
      @department = Department.find(params[:id])
    end

    def department_params
      params.require(:department).permit(:name, :description, :manager_id)
    end
end
