class JobPostingsController < ApplicationController
  before_action :require_hr!, except: %i[ index show ]
  before_action :set_posting, only: %i[ show edit update destroy ]

  def index
    @postings = scoped_postings.includes(:department, :created_by).order(created_at: :desc)
  end

  def show
    @applications = @posting.job_applications.order(created_at: :desc)
  end

  def new
    @posting = JobPosting.new(company: current_company, status: :open)
    load_form_data
  end

  def create
    @posting = JobPosting.new(posting_params.merge(company: current_company, created_by: current_user))
    if @posting.save
      redirect_to @posting, notice: "İlan oluşturuldu."
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    load_form_data
  end

  def update
    if @posting.update(posting_params)
      redirect_to @posting, notice: "İlan güncellendi."
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @posting.destroy!
    redirect_to job_postings_path, notice: "İlan silindi."
  end

  private

    def set_posting
      @posting = scoped_postings.find(params[:id])
    end

    def scoped_postings
      current_company ? JobPosting.where(company: current_company) : JobPosting.all
    end

    def load_form_data
      @departments = scoped_departments.order(:name)
      @positions = Position.where(department_id: @departments.pluck(:id))
    end

    def posting_params
      params.require(:job_posting).permit(:title, :description, :department_id, :position_id, :status, :closes_on)
    end
end
