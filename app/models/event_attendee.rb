class EventAttendee < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection
  belongs_to :event
  # belongs_to :user
end
