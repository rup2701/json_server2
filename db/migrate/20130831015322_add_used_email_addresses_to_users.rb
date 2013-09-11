class AddUsedEmailAddressesToUsers < ActiveRecord::Migration
  def change
    add_column :users, :used_email_addresses, :string
  end
end
