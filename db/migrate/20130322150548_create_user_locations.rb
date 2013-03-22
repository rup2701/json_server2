class CreateUserLocations < ActiveRecord::Migration
  def change
    create_table :user_locations do |t|
      t.string :uid
      t.string :note
      t.decimal :lat
      t.decimal :lng

      t.timestamps
    end
  end
end
