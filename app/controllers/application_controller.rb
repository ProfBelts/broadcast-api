class ApplicationController < ActionController::API
  SECRET_KEY = Rails.application.secret_key_base

  # Encode payload into JWT
  def encode_token(payload)
    JWT.encode(payload, SECRET_KEY)
  end

  # Decode JWT from Authorization header
  def decoded_token
    header = request.headers['Authorization']
    if header
      token = header.split(' ')[1]  # "Bearer <token>"
      begin
        JWT.decode(token, SECRET_KEY, true, algorithm: 'HS256')
      rescue JWT::DecodeError
        nil
      end
    end
  end

  # Current logged-in user
  def current_user
    if decoded_token
      user_id = decoded_token[0]['user_id']
      @current_user ||= User.find_by(id: user_id)
    end
  end

  # Before_action to protect routes
  def authorized
    render json: { message: 'Please log in' }, status: :unauthorized unless current_user
  end
end
