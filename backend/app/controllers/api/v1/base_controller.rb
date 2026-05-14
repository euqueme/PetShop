module Api
  module V1
    class BaseController < ApplicationController
      before_action :set_default_response_format

      rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
      rescue_from ActiveRecord::RecordInvalid, with: :record_invalid

      protected

      def set_default_response_format
        request.format = :json
      end

      def record_not_found(error)
        render json: { error: error.message }, status: :not_found
      end

      def record_invalid(error)
        render json: { errors: error.record.errors }, status: :unprocessable_entity
      end
    end
  end
end
