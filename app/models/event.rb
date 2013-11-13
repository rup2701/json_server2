# == Schema Information
#
# Table name: events
#
#  id          :integer          not null, primary key
#  user_id     :integer
#  event_title :string(255)
#  date        :datetime
#  organizer   :string(255)
#  address     :string(255)
#  city        :string(255)
#  state       :string(255)
#  zip         :string(255)
#  event_type  :string(255)
#  distance    :string(255)
#  created_at  :datetime
#  updated_at  :datetime
#  category    :integer
#

# attr_accessible removed, refer documentation 
# https://github.com/rails/strong_parameters
#
class Event < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection 
  
  belongs_to :user
  validates :user_id, presence: true
  
  has_many :event_attendees, dependent: :destroy
 
  # find all the public events for this session user.
  def self.public_events(*args)
    with_scope(find: {conditions: ["category=? AND user_id != ?", 1, *args[0]] }) do
      all
    end
  end
  
  def fetch_participations
    EventAttendees.all
  end
  
  def destroy_participation!(user)
    self.event_attendees.find_by!(user_id: user.id).destroy
  end
  
  def create_participation!(user)
    self.event_attendees.create!(user_id: user.id)
  end
 
end

