# app/controllers/api/v1/omniauth_callbacks_controller.rb
module Api
  module V1
    class OmniauthCallbacksController < Devise::OmniauthCallbacksController
      skip_before_action :verify_authenticity_token

      def google_oauth2
        @user = User.from_omniauth(request.env['omniauth.auth'])

        if @user.persisted?
          sign_in @user
          token = @user.generate_jwt
          render json: { token: token }
        else
          render json: { error: 'Authentication failed' }, status: :unauthorized
        end
      end

      def facebook
        @user = User.from_omniauth(request.env['omniauth.auth'])

        if @user.persisted?
          sign_in @user
          token = @user.generate_jwt
          render json: { token: token }
        else
          render json: { error: 'Authentication failed' }, status: :unauthorized
        end
      end

    end
  end
end