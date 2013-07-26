class Event < ActiveRecord::Base
  attr_accessible :address, :city, :date, :event_title, :distance, :event_type, :group, :organizer, :state, :zip
  
  belongs_to :user
  validates :user_id, presence:true
  
end
