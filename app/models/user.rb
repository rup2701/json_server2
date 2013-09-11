# == Schema Information
#
# Table name: users
#
#  id         :integer          not null, primary key
#  first_name :string(255)
#  last_name  :string(255)
#  email      :string(255)
#  created_at :datetime
#  updated_at :datetime
#

require 'digest'

class User < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection

  attr_accessor :password
  
  # attribute to signal the model to bypass password validation and 
  # encryption when a user signs up using facebook.
  attr_accessor :sign_up_with_facebook
  
  before_save :encrypt_password, unless: :facebook_user? 
   
  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :password, :presence     => true,
                       :confirmation => true,  # Automatically create the virtual attribute 'password_confirmation'.
                       :length       => { :within => 6..40  },
                       unless: :facebook_user?
   
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i
  validates :email, presence: true, format: { with: VALID_EMAIL_REGEX },
                    uniqueness: { case_sensitive: false }
                     
  has_many :events, dependent: :destroy
  # has_secure_password
  
  has_many :event_attendees
  has_many :participations, through: :event_attendees, source: :event
  has_many :authentications
  
  # all_events: return all events that a user owns and all events that
  # a user is a partcipants.
  def all_events
    self.events + self.participations
  end  
  
  
  # Adds a new fb authentication provider.
  def add_facebook_provider_and_id(provider, uid)
    # Check if the provider already exists, 
    unless authentications.find_by_provider_and_uid(provider, uid)
      Authentication.create :user, provider, uid
    end
  end

  # Adds a new email/password authentication provider.
  def add_email_provider(provider, email, password)
    @provider = nil
    @uid = nil
    # Check if the provider exists.
    unless authentications.find_by_provider_and_uid(provider, email)
      Authenticaton.create :user, provider, email
      puts :user
      user = User.find(self.id)
      user.update(used_email_addresses: email) unless user.email == email
      user.update(password: password)
      user.save
    end
  end

  # Return true if the users's password matches the submitted password
  def has_password?(submitted_password)
    # Compare encrypted_password with the encrypted version of
    # submitted_password.    
    self.encrypted_password == encrypt(submitted_password)
  end

  
  private
  
  def facebook_user?
    sign_up_with_facebook
  end
  
  def encrypt_password
    self.salt = make_salt unless has_password?(password)
    self.encrypted_password = encrypt(password)
  end
  
  def encrypt(string)
    secure_hash("#{salt}--#{string}")
  end
  
  def make_salt
    secure_hash("#{Time.now.utc}--#{password}")
  end
  
  def secure_hash(string)
    Digest::SHA2.hexdigest(string)
  end
  
end
