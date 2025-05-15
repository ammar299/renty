module Api
  module V1
    module Users
      class RegistrationsController < Devise::RegistrationsController
        skip_before_action :verify_authenticity_token
        respond_to :json

        def create
          build_resource(sign_up_params)

          if resource.save
            sign_up(resource_name, resource)
            render json: {
              message: 'User registered successfully.',
              user: resource
            }, status: :created
          else
            render json: {
              errors: resource.errors.full_messages
            }, status: :unprocessable_entity
          end
        end

        protected

        # Devise tries to use flash messages in these. We override to disable them.
        def sign_up(resource_name, resource)
          true
        end

        def respond_with(resource, _opts = {})
          # Override to prevent Devise from using flash
        end
      end
    end
  end
end
