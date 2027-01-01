json.extract! customer_wish, :id, :firstname, :fm, :pic, :created_at, :updated_at
json.url customer_wish_url(customer_wish, format: :json)
