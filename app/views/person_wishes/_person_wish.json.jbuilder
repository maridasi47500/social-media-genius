json.extract! person_wish, :id, :customer_wish_id, :person_id, :wish_type, :time_spent, :city_id, :begin_date, :end_date, :description, :created_at, :updated_at
json.url person_wish_url(person_wish, format: :json)
