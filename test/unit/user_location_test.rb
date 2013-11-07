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
#  created_at         :datetime
#  updated_at         :datetime
#  timestamp          :datetime
#  event_id           :integer
#

require 'test_helper'

class UserLocationTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
