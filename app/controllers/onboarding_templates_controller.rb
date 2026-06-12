class OnboardingTemplatesController < ApplicationController
  before_action :require_hr!
  before_action :set_template, only: %i[ show edit update destroy assign ]

  def index
    @templates = OnboardingTemplate.where(company: current_company).includes(:onboarding_tasks)
  end

  def show
  end

  def new
    @template = OnboardingTemplate.new(company: current_company)
  end

  def create
    @template = OnboardingTemplate.new(template_params.merge(company: current_company))
    if @template.save
      redirect_to @template, notice: "Onboarding şablonu oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @template.update(template_params)
      redirect_to @template, notice: "Güncellendi."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @template.destroy!
    redirect_to onboarding_templates_path, notice: "Silindi."
  end

  def assign
    employee = Employee.find(params[:employee_id])
    @template.onboarding_tasks.each do |task|
      employee.employee_onboarding_tasks.find_or_create_by!(onboarding_task: task)
    end
    redirect_to employee, notice: "Onboarding görevleri atandı."
  end

  private

    def set_template
      @template = OnboardingTemplate.where(company: current_company).find(params[:id])
    end

    def template_params
      params.require(:onboarding_template).permit(:name, :description,
        onboarding_tasks_attributes: [ :id, :title, :description, :position, :_destroy ])
    end
end
