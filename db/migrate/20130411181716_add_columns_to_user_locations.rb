class AddColumnsToUserLocations < ActiveRecord::Migration
  def change
    add_column :user_locations, :timestamp, :timestamp
  end
end
