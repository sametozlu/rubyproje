class ShiftAssignmentsController < ApplicationController
  before_action :require_hr!

  def create
    @assignment = ShiftAssignment.new(assignment_params)
    if @assignment.save
      redirect_to shifts_path, notice: "Vardiya atandı."
    else
      redirect_to shifts_path, alert: @assignment.errors.full_messages.to_sentence
    end
  end

  def destroy
    ShiftAssignment.find(params[:id]).destroy!
    redirect_to shifts_path, notice: "Atama silindi."
  end

  private

    def assignment_params
      params.require(:shift_assignment).permit(:employee_id, :shift_id, :work_date, :notes)
    end
end
