# == Schema Information
#
# Table name: events
#
#  id          :integer          not null, primary key
#  user_id     :integer
#  event_title :string(255)
#  date        :datetime
#  organizer   :string(255)
#  address     :string(255)
#  city        :string(255)
#  state       :string(255)
#  zip         :string(255)
#  event_type  :string(255)
#  distance    :string(255)
#  created_at  :datetime
#  updated_at  :datetime
#  category    :integer
#

require 'spec_helper'

describe Event do 
  
  let(:user) { FactoryGirl.create(:user) }
  
  before do
    @event = user.events.build(event_title:'Marina run',
                 organizer: 'Rupesh Pandey',
                 address: 'Marina Blvd',
                 city: 'San Francisco',
                 state: 'CA',
                 zip: '94123',
                 event_type: 'Run',
                 distance: '5 mi',
                 user_id: user.id)
  end

  it { should be_valid }
  
  subject { @event }
  
  # The user/event association is event.user, which simply returns the event’s owner (user). 
  #  We can test this with the it and its methods as follows: 
  it { should respond_to(:user) }
  its(:user) { should eq user }
  
  describe "when user_id is not present" do
    before { @event.user_id = nil }
    it { should_not be_valid }
  end
end
