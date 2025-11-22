class UsersController < ApplicationController
  def create
    user = User.new(user_params)
    if user.save
      token = encode_token({ user_id: user.id, exp: 24.hours.from_now.to_i })
      render json: { user: user, token: token }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :password)
  end
end
