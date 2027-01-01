class CreatePersonWishes < ActiveRecord::Migration[8.1]
  def change
    create_table :person_wishes do |t|
      t.references :customer_wish, null: false, foreign_key: true
      t.references :person, null: false, foreign_key: true
      t.string :wish_type
      t.string :time_spent
      t.references :city, null: false, foreign_key: true
      t.string :begin_date
      t.string :end_date
      t.string :description

      t.timestamps
    end
  end
end
