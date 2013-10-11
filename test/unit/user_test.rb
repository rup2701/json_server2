# == Schema Information
#
# Table name: users
#
#  id                   :integer          not null, primary key
#  first_name           :string(255)
#  last_name            :string(255)
#  email                :string(255)
#  created_at           :datetime
#  updated_at           :datetime
#  salt                 :string(255)
#  encrypted_password   :string(255)
#  used_email_addresses :string(255)
#

require 'test_helper'

class UserTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
