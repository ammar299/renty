Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      devise_for :users,
        controllers: {
          registrations: 'api/v1/users/registrations',
          sessions: 'api/v1/users/sessions'
        }
    end
  end

  # namespace :api do
  #   namespace :v1 do
  #     namespace :users do 
  #       post 'password/forgot', to: 'passwords#create'
  #       post 'password/reset', to: 'passwords#update'
  #       post 'auth/google', to: 'omniauth_callbacks#google_oauth2'
  #       post 'auth/facebook', to: 'omniauth_callbacks#facebook'
  #     end
  #   end
  # end

  # Custom routes can be added here
end