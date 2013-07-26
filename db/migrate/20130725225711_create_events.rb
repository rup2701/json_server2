class CreateEvents < ActiveRecord::Migration
  def change
    create_table :events do |t|
      t.integer :user_id
      t.string :event_title
      t.datetime :date
      t.string :organizer
      t.string :address
      t.string :city
      t.string :state
      t.string :zip
      t.string :event_type
      t.boolean :group
      t.string :distance

      t.timestamps
    end
    add_index :events, [:user_id, :date]
  end
end
