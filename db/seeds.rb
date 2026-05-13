# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

podcast = Podcast.find_or_create_by!(title: "Ruby on Rails ile Geleceğe Dönüş") do |p|
  p.description = "Ruby on Rails teknolojilerini, yeniliklerini ve güncel yazılım dünyasını konuştuğumuz haftalık podcastimiz."
end

Episode.find_or_create_by!(podcast: podcast, title: "Bölüm 1: Rails 8'e Giriş", season_number: 1, episode_number: 1)
Episode.find_or_create_by!(podcast: podcast, title: "Bölüm 2: Active Storage Kullanımı", season_number: 1, episode_number: 2)
