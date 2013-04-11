class UserLocation < ActiveRecord::Base
  attr_accessible :lat, :lng, :note, :uid, :accuracy, :speed, :altitude, :heading, :num_updates, :significant_update, :battery_lvl, :timestamp
  
end
