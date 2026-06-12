module Authorization
  extend ActiveSupport::Concern

  class NotAuthorizedError < StandardError; end

  included do
    rescue_from NotAuthorizedError, with: :handle_not_authorized
    helper_method :current_user, :current_employee
  end

  private

    def current_user
      Current.user
    end

    def current_employee
      current_user&.employee
    end

    def require_hr!
      authorize_role!(:hr)
    end

    def require_manager_or_hr!
      return if current_user&.hr? || current_user&.manager?

      raise NotAuthorizedError
    end

    def authorize_role!(*roles)
      return if current_user && roles.map(&:to_s).include?(current_user.role)

      raise NotAuthorizedError
    end

    def authorize_employee_access!(employee)
      return if current_user&.hr?
      return if current_user&.manager? && manages_employee?(employee)
      return if current_employee == employee

      raise NotAuthorizedError
    end

    def manages_employee?(employee)
      return false unless current_employee

      employee.manager_id == current_employee.id
    end

    def handle_not_authorized
      redirect_to root_path, alert: "Bu işlem için yetkiniz yok."
    end
end
