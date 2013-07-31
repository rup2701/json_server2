# == Schema Information
#
# Table name: user_locations
#
#  id                 :integer          not null, primary key
#  uid                :string(255)
#  note               :string(255)
#  lat                :decimal(, )
#  lng                :decimal(, )
#  accuracy           :integer
#  speed              :decimal(, )
#  altitude           :integer
#  heading            :string(255)
#  num_updates        :integer
#  significant_update :boolean
#  battery_lvl        :decimal(, )
#  created_at         :datetime         not null
#  updated_at         :datetime         not null
#  timestamp          :datetime
#

class UserLocation < ActiveRecord::Base
  include ActiveModel::ForbiddenAttributesProtection
  # attr_accessible :lat, :lng, :note, :uid, :accuracy, :speed, :altitude, :heading, :num_updates, :significant_update, :battery_lvl, :timestamp
  
end
