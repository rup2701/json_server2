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

  # If a user doesn't have this provider associated, add it to their account.
  def self.find_or_create(provider, profile)
    if ( provider == "facebook")
      logger.debug "Creating FB user"
      logger.debug profile
      unless auth = find_by_provider_and_uid(provider, profile['id'])
        # user = User.find_or_create_by :first_name => profile['first_name'], :last_name => profile['last_name'], :email => profile['email']
        user = User.new(:first_name => profile['first_name'], :last_name => profile['last_name'], :email => profile['email'])
        user.sign_up_with_facebook = true
        user.save
        auth = self.find_or_create_by :user => user, :provider => provider, :uid => profile['id']
      end
    else
      unless auth = find_by_provider_and_uid(provider, profile['email'])
        user = User.find_or_create_by :first_name => profile['first_name'], :last_name => profile['last_name'], :email => profile['email'], :password => profile[:password], :password_confirmation => profile[:password_confirmation]
        auth = create :user => user, :provider => provider, :uid => profile['email']
      end
    end
    logger.debug auth.inspect
    auth
  end
end
