# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'factory_bot_rails'
require 'open-uri'

include FactoryBot::Syntax::Methods

Character.delete_all

puts "Creating Random Characters..."
5.times do
  character = create(:character)
  file = URI.open("https://picsum.photos/300/300")
  character.image.attach(io: file, filename: "char#{character.id}.jpg")
end

puts "Ready!"