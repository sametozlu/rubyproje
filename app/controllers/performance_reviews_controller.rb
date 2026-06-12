class PerformanceReviewsController < ApplicationController
  before_action :require_manager_or_hr!
  before_action :set_review, only: %i[ show edit update destroy ]

  def index
    @reviews = scoped_reviews.includes(employee: :user, reviewer: :employee).order(year: :desc, created_at: :desc)
  end

  def show
  end

  def new
    @review = PerformanceReview.new(year: Date.current.year, reviewer: current_user)
    @employees = assignable_employees
  end

  def create
    @review = PerformanceReview.new(review_params.merge(reviewer: current_user))
    if @review.save
      audit!("performance_review.created", auditable: @review)
      redirect_to @review, notice: "Performans değerlendirmesi oluşturuldu."
    else
      @employees = assignable_employees
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @employees = assignable_employees
  end

  def update
    if @review.update(review_params)
      audit!("performance_review.updated", auditable: @review)
      redirect_to @review, notice: "Güncellendi."
    else
      @employees = assignable_employees
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @review.destroy!
    redirect_to performance_reviews_path, notice: "Silindi."
  end

  private

    def set_review
      @review = scoped_reviews.find(params[:id])
    end

    def scoped_reviews
      if current_user.hr?
        PerformanceReview.all
      elsif current_employee
        PerformanceReview.where(employee_id: current_employee.subordinates.pluck(:id))
      else
        PerformanceReview.none
      end
    end

    def assignable_employees
      if current_user.hr?
        scoped_employees_base.active_employees.includes(:user)
      else
        current_employee.subordinates.active_employees.includes(:user)
      end
    end

    def review_params
      params.require(:performance_review).permit(:employee_id, :year, :quarter, :score, :goals, :feedback, :status)
    end
end
