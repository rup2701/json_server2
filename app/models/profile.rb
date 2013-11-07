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

class Profile < ActiveRecord::Base
    include ActiveModel::ForbiddenAttributesProtection 
end
