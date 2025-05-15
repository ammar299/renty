class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: JwtDenylist



  def generate_jwt
    JWT.encode(
      { id: id, exp: 1.day.from_now.to_i },
      ENV.fetch('DEVISE_JWT_SECRET_KEY'),
      'HS256'
    )
  end

  def send_password_reset_email
    raw, hashed = Devise.token_generator.generate(User, :reset_password_token)
    self.reset_password_token = hashed
    self.reset_password_sent_at = Time.now.utc
    save(validate: false)
    
    # Send email with the raw token
    UserMailer.password_reset(self, raw).deliver_now
  end

  # app/models/user.rb
  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      # Add any additional fields from auth
    end
  end

end