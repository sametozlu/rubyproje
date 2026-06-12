class JobApplicationsController < ApplicationController
  before_action :require_hr!
  before_action :set_application, only: %i[ update ]

  def create
    @posting = JobPosting.find(params[:job_posting_id])
    @application = @posting.job_applications.build(application_params)
    if @application.save
      redirect_to @posting, notice: "Başvuru eklendi."
    else
      redirect_to @posting, alert: @application.errors.full_messages.to_sentence
    end
  end

  def update
    if @application.update(application_params)
      redirect_to @application.job_posting, notice: "Başvuru güncellendi."
    else
      redirect_to @application.job_posting, alert: "Güncellenemedi."
    end
  end

  private

    def set_application
      @application = JobApplication.find(params[:id])
    end

    def application_params
      params.require(:job_application).permit(:full_name, :email, :phone, :cover_letter, :status, :notes)
    end
end
