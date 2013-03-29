class CreateUserLocations < ActiveRecord::Migration
  def change
    create_table :user_locations do |t|
      t.string :uid
      t.string :note
      t.decimal :lat
      t.decimal :lng

      t.integer :accuracy
      t.decimal :speed
      t.integer :altitude
      t.string :heading
      t.integer :num_updates
      t.boolean :significant_update
      t.boolean :standard_update
      
      t.decimal :battery_lvl
      
      t.timestamps
    end
  end
end
