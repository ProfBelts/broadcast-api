# app/controllers/api/v1/device_tokens_controller.rb
class Api::V1::DeviceTokensController < ApplicationController
    before_action :authorized
  
    # POST /api/v1/device_tokens
    def create
      dt = current_user.device_tokens.new(device_token_params)
      if dt.save
        render json: dt, status: :created
      else
        render json: { errors: dt.errors.full_messages }, status: :unprocessable_entity
      end
    end
  
    # GET /api/v1/device_tokens
    def index
      render json: current_user.device_tokens, status: :ok
    end
  
    private
  
    def device_token_params
      params.permit(:token, :platform)
    end
  end
  