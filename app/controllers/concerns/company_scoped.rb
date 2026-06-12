module CompanyScoped
  extend ActiveSupport::Concern

  private

    def current_company
      current_user&.company
    end

    def scoped_departments
      return Department.all unless current_company

      Department.where(company: current_company)
    end

    def scoped_employees_base
      return Employee.all unless current_company

      Employee.for_company(current_company)
    end
end
