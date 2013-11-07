class RemoveGroupFromEvents < ActiveRecord::Migration
  def change
    remove_column :events, :group, :string
  end
end
