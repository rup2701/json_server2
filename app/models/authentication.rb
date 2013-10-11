# == Schema Information
#
# Table name: authentications
#
#  id         :integer          not null, primary key
#  provider   :string(255)
#  uid        :string(255)
#  user_id    :integer
#  created_at :datetime
#  updated_at :datetime
#

class Authentication < ActiveRecord::Base
  belongs_to :user
  validates :provider, :uid, :presence => true
  
  def self.find_or_create_facebook_profile(profile)
      logger.debug "Creating FB user"
      logger.debug profile
      logger.debug "Email from fb profile: #{profile["email"]}"
      # validate that authentication exists using the application id from the facebook auth token.
      unless auth = find_by_provider_and_uid(:facebook, profile['id'])
        # check for user with this email
        logger.debug "Email from fb profile: #{profile["email"]}"
        user = User.find_by_email(profile["email"])
 
        if user.nil?     
          # new account, create a new user.
          user = User.new first_name: profile["first_name"], last_name: profile["last_name"], email: profile["email"] 
          # by pass the password validation step
          user.sign_up_with_facebook = true
          user.save
        end
        
        # add a new authentication provider for this user.
        auth = self.create user: user, provider: "facebook", uid: profile['id']
      end
      logger.debug "AUTH: #{auth.inspect}"
      auth
  end
  
  def self.find_or_create_email_profile(params = {})
    unless auth = find_by_provider_and_uid("email", params[:session][:email])
      logger.debug params[:session]
      # user = User.find_or_create_by :first_name => profile['first_name'], :last_name => profile['last_name'], :email => profile['email'], :password => profile[:password], :password_confirmation => profile[:password_confirmation]
      user = User.authenticate(params[:session][:email],  
                             params[:session][:password])
      if user.nil?
        logger.debug "Unable to create or authenticate a user."
      end

      auth = create user: user, provider: provider, uid: params[:session][:email]
    end
    logger.debug "Authentication done: #{auth.inspect}"
    auth
  end
  
end
