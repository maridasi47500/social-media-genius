class CreateCustomerWishes < ActiveRecord::Migration[8.1]
  def change
    create_table :customer_wishes do |t|
      t.string :firstname
      t.string :fm
      t.string :pic

      t.timestamps
    end
  end
end
