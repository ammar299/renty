Devise.setup do |config|
  config.jwt do |jwt|
    jwt.secret = ENV.fetch('DEVISE_JWT_SECRET_KEY') { 
      # Fallback if ENV var isn't set
      Rails.application.secret_key_base 
    }
    jwt.expiration_time = 1.day.to_i
  end
end