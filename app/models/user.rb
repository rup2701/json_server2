# == Schema Information
#
# Table name: users
#
#  id         :integer          not null, primary key
#  first_name :string(255)
#  last_name  :string(255)
#  email      :string(255)
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class User < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection
  # attr_accessible :email, :first_name, :last_name
  
  has_many :events, dependent: :destroy
  # has_secure_password
  
  has_many :event_attendees
  has_many :participations, through: :event_attendees, source: :event
  
  def all_events
    self.events + self.participations
    # Array my_events = self.events
    # if self.participations.empty? == false
      # se + self.participations 
    # end
   # # return my_events
  end
    
end