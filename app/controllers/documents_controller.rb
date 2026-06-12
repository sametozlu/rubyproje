class DocumentsController < ApplicationController
  before_action :set_document, only: %i[ show destroy download ]
  before_action :authorize_document_access!, only: %i[ show destroy download ]

  def index
    @documents = scoped_documents.includes(:employee, :uploaded_by).order(created_at: :desc)
  end

  def show
  end

  def new
    @document = Document.new
    load_form_collections
  end

  def create
    @document = Document.new(document_params)
    @document.uploaded_by = current_user

    if @document.save
      audit!("document.uploaded", auditable: @document)
      redirect_to @document, notice: "Evrak yüklendi."
    else
      load_form_collections
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    require_hr!
    @document.destroy!
    audit!("document.deleted", auditable: @document)
    redirect_to documents_path, notice: "Evrak silindi."
  end

  def download
    redirect_to rails_blob_path(@document.file, disposition: "attachment")
  end

  private

    def set_document
      @document = Document.find(params[:id])
    end

    def authorize_document_access!
      authorize_employee_access!(@document.employee)
    end

    def scoped_documents
      if current_user.hr?
        Document.all
      elsif current_user.manager? && current_employee
        employee_ids = current_employee.subordinates.pluck(:id) + [ current_employee.id ]
        Document.where(employee_id: employee_ids)
      else
        current_employee&.documents || Document.none
      end
    end

    def load_form_collections
      @employees = if current_user.hr?
        Employee.active_employees.includes(:user)
      elsif current_user.manager? && current_employee
        Employee.where(id: current_employee.subordinates.pluck(:id) + [ current_employee.id ])
      else
        Employee.where(id: current_employee.id)
      end
    end

    def document_params
      params.require(:document).permit(:employee_id, :title, :document_type, :description, :file)
    end
end
