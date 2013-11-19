# == Schema Information
#
# Table name: profiles
#
#  id           :integer          not null, primary key
#  first_name   :string(255)
#  last_name    :string(255)
#  phone_mobile :integer
#  created_at   :datetime
#  updated_at   :datetime
#

# This ActiveRecord class is used for reading and writing a user's personal
# profile information. Instances of this class is frist created when a user
# first signs up using either facebook or email/password combination.

class Profile < ActiveRecord::Base
    include ActiveModel::ForbiddenAttributesProtection 
end
