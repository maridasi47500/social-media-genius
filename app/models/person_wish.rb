class PersonWish < ApplicationRecord
  belongs_to :customer_wish
  belongs_to :person
  belongs_to :city
end
