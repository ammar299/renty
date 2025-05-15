module Api
  module V1
    module Users
      class SessionsController < Devise::SessionsController
        skip_before_action :verify_authenticity_token
        respond_to :json

        # 🚫 Prevent Devise from using flash or redirect
        private def verify_signed_out_user; end

        def create
          user = User.find_by(email: params[:user][:email])

          if user&.valid_password?(params[:user][:password])
            sign_in(user)
            token = request.env['warden-jwt_auth.token']
            render json: { message: 'Signed in successfully', token: token }, status: :created
          else
            render json: { error: 'Invalid email or password' }, status: :unauthorized
          end
        end

        def destroy
          if current_user
            sign_out(current_user)
            render json: { message: 'Signed out successfully.' }, status: :ok
          else
            render json: { error: 'User not signed in' }, status: :unauthorized
          end
        end

        protected

        def respond_with(resource, _opts = {})
          render json: { message: 'Logged in.', user: resource }, status: :ok
        end

        def respond_to_on_destroy
          head :no_content
        end

      end
    end
  end
end
