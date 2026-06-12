module Api
  module V1
    class BaseController < ApplicationController
      skip_forgery_protection
      before_action :require_authentication

      private

        def render_json(data, status: :ok)
          render json: data, status: status
        end
    end
  end
end
