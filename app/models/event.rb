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
  include GeoKit::Geocoders

  # relationships
  belongs_to :user
  has_many :event_attendees, dependent: :destroy
 
  # validations
  validates :user_id, presence: true 
  validates :address, :city, :state, :zip, presence: true
  
  # callbacks
  # before_save :geolocate
  before_destroy :mark_deleted
  
  def to_s
    "#{address} #{city}, #{state} #{zip}"
  end
  
  
  protected
  
  # Add user as a particpant to this event.
  def create_participation!(user)
    logger.debug "Adding user as a particpant to this event."
    self.event_attendees.create!(user_id: user.id)
  end
  
  # Fetch all particpations for this event.
  def fetch_participations
    logger.debug "Fetching all participations for event with id #{self.id} and title: #{self.event_title}"
    EventAttendees.all
  end
  
  # Remove the user from this event as a particpant.
  def destroy_participation!(user)
    logger.debug "Removing user with id: #{user.id} from event: #{self.event_title}"
    self.event_attendees.find_by!(user_id: user.id).destroy
  end
  
  # find all the public events for this session user.
  def self.public_events(*args)
    logger.info  args[0]
    with_scope(find: {conditions: ["category=? AND user_id != ?", 1, *args[0]] }) do
      all
    end
  end
  
  
  
  
  # Mark this event as deleted. While fetching events, only events that have deleted_at column 
  # as null is returned. 
  def mark_deleted
     update_attribute(:deleted_at, Time.now) 
     false
  end
  
  
  def geolocate
    res = GoogleGeocoder.geocode(to_s)
    return false if not res.success
    
    self.latitude = res.lat
    self.longitude = res.lng
  end

  
  
end

