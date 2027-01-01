class Person < ApplicationRecord
  belongs_to :job
  belongs_to :city
  def title
    name
  end
end
