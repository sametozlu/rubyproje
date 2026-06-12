class ProfilesController < ApplicationController
  before_action :ensure_employee_profile!

  def show
    @employee = current_employee
    @leave_requests = @employee.leave_requests.order(created_at: :desc).limit(10)
    @payrolls = @employee.payroll_summaries.order(year: :desc, month: :desc).limit(6)
    @documents = @employee.documents.order(created_at: :desc).limit(5)
    @onboarding_tasks = @employee.employee_onboarding_tasks.includes(:onboarding_task)
    @pending_changes = @employee.profile_change_requests.pending
  end

  def edit
    @employee = current_employee
  end

  def update
    @employee = current_employee
    created = 0
    ProfileChangeRequest::FIELD_LABELS.each_key do |field|
      value = profile_params[field]
      next if value.blank?
      next if value.to_s == @employee.public_send(field).to_s

      @employee.profile_change_requests.create!(
        field_name: field,
        old_value: @employee.public_send(field),
        new_value: value,
        status: :pending
      )
      created += 1
    end
    notice = created.positive? ? "Değişiklik talepleriniz İK onayına gönderildi." : "Değişiklik yapılmadı."
    redirect_to profile_path, notice: notice
  rescue ActiveRecord::RecordInvalid => e
    flash.now[:alert] = e.message
    render :edit, status: :unprocessable_entity
  end

  private

    def ensure_employee_profile!
      return if current_employee

      redirect_to root_path, alert: "Çalışan profiliniz bulunamadı."
    end

    def profile_params
      params.require(:employee).permit(:phone, :address, :city, :emergency_contact_name, :emergency_contact_phone)
    end
end
