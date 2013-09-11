# == Schema Information
#
# Table name: event_attendees
#
#  id         :integer          not null, primary key
#  event_id   :integer
#  user_id    :integer
#  created_at :datetime
#  updated_at :datetime
#

class EventAttendee < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection
  belongs_to :event
  # belongs_to :user
end
