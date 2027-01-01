class CustomerWish < ApplicationRecord
  has_one :person_wish
  #has_one :voyage_wish
  #has_one :relationship_wish
  #has_one :job_wish
end
