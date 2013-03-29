class UserLocation < ActiveRecord::Base
  attr_accessible :lat, :lng, :note, :uid, :accuracy, :speed, :altitude, :heading, :num_updates, :significant_update, :standard_update, :battery_lvl
  
end
