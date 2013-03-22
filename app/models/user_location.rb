class UserLocation < ActiveRecord::Base
  attr_accessible :lat, :lng, :note, :uid
end
