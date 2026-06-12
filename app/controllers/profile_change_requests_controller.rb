class ProfileChangeRequestsController < ApplicationController
  before_action :require_hr!
  before_action :set_request, only: %i[ approve reject ]

  def index
    @requests = ProfileChangeRequest.pending.includes(employee: :user).order(created_at: :desc)
  end

  def approve
    @request.approve!(reviewer: current_user)
    redirect_to profile_change_requests_path, notice: "Değişiklik onaylandı."
  end

  def reject
    @request.reject!(reviewer: current_user)
    redirect_to profile_change_requests_path, notice: "Değişiklik reddedildi."
  end

  private

    def set_request
      @request = ProfileChangeRequest.find(params[:id])
    end
end
