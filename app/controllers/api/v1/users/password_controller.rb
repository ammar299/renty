# app/controllers/api/v1/passwords_controller.rb
module Api
  module V1
    class PasswordsController < Devise::PasswordsController
      skip_before_action :verify_authenticity_token
      respond_to :json

      def create
        user = User.find_by(email: params[:user][:email])
        if user
          user.send_password_reset_email
          render json: { message: 'Password reset instructions sent' }
        else
          render json: { error: 'Email not found' }, status: :not_found
        end
      end

      def update
        user = User.reset_password_by_token(reset_params)
        if user.errors.empty?
          render json: { message: 'Password updated successfully' }
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def reset_params
        params.require(:user).permit(:reset_password_token, :password, :password_confirmation)
      end
    end
  end
end