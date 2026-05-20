# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Flat.destroy_all

puts "Creating flats..."
Flat.create!(
  name: 'Light & Spacious Garden Flat London',
  address: '10 Clifton Gardens London W9 1DT',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory',
  price_per_night: 75,
  number_of_guests: 3
)

Flat.create!(
  name: 'Spacious Flat For Your Family',
  address: '150 Victoria Road London',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen with an incredible view on Big Ben',
  price_per_night: 100,
  number_of_guests: 4
)

Flat.create!(
  name: 'Light Garden Flat London',
  address: '23 Elizabeth Square London',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful garden',
  price_per_night: 100,
  number_of_guests: 4
)

Flat.create!(
  name: 'Beautiful & Romantic Flat London',
  address: '12 Natural Parc London',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area and a large kitchen',
  price_per_night: 50,
  number_of_guests: 2
)
puts "Finished! Created #{Flat.count} flats."
