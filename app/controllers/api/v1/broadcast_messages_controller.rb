class Api::V1::BroadcastMessagesController < ApplicationController
    before_action :authorized
    before_action :set_broadcast_message, only: [:show, :update, :destroy, :send_broadcast]
  
    # GET /api/v1/broadcast_messages
    def index
      broadcasts = current_user.broadcast_messages
      render json: broadcasts, status: :ok
    end
  
    # POST /api/v1/broadcast_messages
    def create
      bm = current_user.broadcast_messages.new(broadcast_message_params)
  
      if bm.save
        render json: bm, status: :created
      else
        render json: { errors: bm.errors.full_messages }, status: :unprocessable_entity
      end
  
    rescue ActionController::ParameterMissing => e
      render json: { error: e.message }, status: :bad_request
    rescue => e
      render json: { error: "Something went wrong: #{e.message}" }, status: :internal_server_error
    end
  
    # GET /api/v1/broadcast_messages/:id
    def show
      render json: @broadcast_message, status: :ok
    end
  
    # PUT /api/v1/broadcast_messages/:id
    def update
      if @broadcast_message.update(broadcast_message_params)
        render json: @broadcast_message, status: :ok
      else
        render json: { errors: @broadcast_message.errors.full_messages }, status: :unprocessable_entity
      end
    end
  
    # DELETE /api/v1/broadcast_messages/:id
    def destroy
      @broadcast_message.destroy
      render json: { message: "Broadcast deleted successfully" }, status: :ok
    end
  
    # POST /api/v1/broadcast_messages/:id/send
    def send_broadcast
      device_tokens = DeviceToken.pluck(:token)
  
      if device_tokens.empty?
        return render json: { error: "No registered devices" }, status: :unprocessable_entity
      end
  
      device_tokens.each do |token|
        puts "Sending '#{@broadcast_message.title}' to #{token}"
      end
  
      @broadcast_message.update(status: "sent")
  
      render json: { 
        message: "Broadcast sent successfully", 
        broadcast: @broadcast_message 
      }, status: :ok
  
    rescue => e
      render json: { error: "Failed to send broadcast: #{e.message}" }, status: :internal_server_error
    end
  
    private
  
    def set_broadcast_message
      @broadcast_message = current_user.broadcast_messages.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Broadcast not found" }, status: :not_found
    end
  
    def broadcast_message_params
      params.permit(:title, :body, :status)
    end
  end
  