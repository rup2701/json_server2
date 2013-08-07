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
#  group       :boolean
#  distance    :string(255)
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

# attr_accessible removed, refer documentation 
# https://github.com/rails/strong_parameters
#
class Event < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection 
  # attr_accessible :address, :city, :date, :event_title, :distance, :event_type, :group, :organizer, :state, :zip
  
  belongs_to :user
  validates :user_id, presence: true
  
  has_many :event_attendees, dependent: :destroy
 
  
  
  # def all_events
    # self.event_attendees.find_by!(user_id)
  # end
#   
  def destroy_participation!(user)
    self.event_attendees.find_by!(user_id: user.id).destroy
  end
  
  def create_participation!(user)
    self.event_attendees.create!(user_id: user.id)
  end
 
end
