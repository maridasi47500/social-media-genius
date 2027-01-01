class AddFmToPeople < ActiveRecord::Migration[8.1]
  def change
    add_column :people, :fm, :string
  end
end
