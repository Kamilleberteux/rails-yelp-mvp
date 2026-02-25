# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "faker"

Restaurant.destroy_all
restaurants = []
puts "destroy"

30.times do
  category = [ "chinese", "italian", "japanese", "french", "belgian" ].sample
  restaurants.push(Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.street_address,
    phone_number: Faker::PhoneNumber.cell_phone_with_country_code,
    category: category
  )
  )
end
puts "Restaurants created"

restaurants.each do |r|
  puts r.id
  5.times do
    resto = Review.new(content: Faker::Restaurant.review, rate: rand(0..5))
    resto.restaurant = r
    resto.save!
  end
end

  puts "Number of Restaurant #{Restaurant.count} and #{Review.count}"
