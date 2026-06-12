class ShiftsController < ApplicationController
  before_action :require_hr!
  before_action :set_shift, only: %i[ edit update destroy ]

  def index
    @shifts = Shift.where(company: current_company).order(:start_time)
    @assignments = ShiftAssignment.where(shift_id: @shifts.pluck(:id), work_date: week_range)
                                  .includes(:employee, :shift)
  end

  def new
    @shift = Shift.new(company: current_company)
  end

  def create
    @shift = Shift.new(shift_params.merge(company: current_company))
    if @shift.save
      redirect_to shifts_path, notice: "Vardiya oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @shift.update(shift_params)
      redirect_to shifts_path, notice: "Güncellendi."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @shift.destroy!
    redirect_to shifts_path, notice: "Silindi."
  end

  private

    def set_shift
      @shift = Shift.where(company: current_company).find(params[:id])
    end

    def shift_params
      params.require(:shift).permit(:name, :start_time, :end_time, :color)
    end

    def week_range
      Date.current.beginning_of_week..Date.current.end_of_week
    end
end
