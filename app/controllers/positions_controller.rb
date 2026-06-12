class PositionsController < ApplicationController
  before_action :require_hr!
  before_action :set_position, only: %i[ show edit update destroy ]

  def index
    @positions = Position.includes(:department).order("departments.name", :title)
  end

  def show
  end

  def new
    @position = Position.new
    @departments = Department.order(:name)
  end

  def create
    @position = Position.new(position_params)

    if @position.save
      audit!("position.created", auditable: @position)
      redirect_to @position, notice: "Pozisyon oluşturuldu."
    else
      @departments = Department.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @departments = Department.order(:name)
  end

  def update
    if @position.update(position_params)
      audit!("position.updated", auditable: @position)
      redirect_to @position, notice: "Pozisyon güncellendi."
    else
      @departments = Department.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @position.destroy!
    audit!("position.deleted", metadata: { title: @position.title })
    redirect_to positions_path, notice: "Pozisyon silindi."
  end

  private

    def set_position
      @position = Position.find(params[:id])
    end

    def position_params
      params.require(:position).permit(:title, :description, :level, :department_id)
    end
end
