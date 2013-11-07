class AddEventIdToUserLocations < ActiveRecord::Migration
  def change
    add_column :user_locations, :event_id, :integer
  end
end
