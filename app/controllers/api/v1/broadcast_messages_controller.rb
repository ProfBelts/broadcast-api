class Api::V1::BroadcastMessagesController < ApplicationController
    before_action :authorized
    before_action :set_broadcast_message, only: [:show, :update, :destroy]


    def index 
        broadcasts = current_user.broadcast_messages
        render json: broadcasts, status: :ok
    end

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

  def show
        broadcast = current_user.broadcast_messages.find(params[:id])
        render json: broadcast, status: :ok
    
    rescue ActiveRecord::RecordNotFound
        render json: { error: "Broadcast not found" }, status: :not_found
  end
  

    def update
        if @broadcast_message.update(broadcast_message_params)
          render json: @broadcast_message, status: :ok
        else
          render json: { errors: @broadcast_message.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def destroy
        @broadcast_message.destroy
        render json: { message: "Broadcast deleted successfully" }, status: :ok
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
