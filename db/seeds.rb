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
ParkFeature.destroy_all
ParkAsset.destroy_all
Park.destroy_all
Feature.destroy_all
AssetType.destroy_all


require 'csv'
require 'parallel'
require_relative '../app/services/park_importer'

csv_path = Rails.root.join('db/Parks_and_Open_Space_20260318.csv')

rows = []
CSV.foreach(csv_path, headers: true) do |row|
  rows << row
end

puts "Start importing #{rows.size} parks..."

Parallel.each(rows, in_threads: 5) do |row|
  ParkImporter.call(row)
end

puts "Finished importing parks with random Unsplash 'park' images!"

csv_path = Rails.root.join('db/Recreation_Complex_20260318.csv')
rows = CSV.read(csv_path, headers: true)


feature_columns = [
  'Arena', 'Community Centre', 'Indoor Pool', 'Indoor Soccer',
  'Library', 'Outdoor Pool', 'Fitness Leisure Centre', 'Skate Park',
  'Spray Pad', 'Wading Pool'
]

puts "Start creating Features..."

feature_columns.each do |col|
  Feature.find_or_create_by!(name: col)
end

puts "Finished creating Features!"

csv_path = Rails.root.join('db/Recreation_Complex_20260318.csv')
rows = CSV.read(csv_path, headers: true)

feature_columns = [
  'Arena', 'Community Centre', 'Indoor Pool', 'Indoor Soccer',
  'Library', 'Outdoor Pool', 'Fitness Leisure Centre', 'Skate Park',
  'Spray Pad', 'Wading Pool'
]

puts "Start creating ParkFeature associations..."

rows.each do |row|
  park_name = row['Complex Name']&.strip
  next if park_name.blank?

  park = Park.find_by(park_name: park_name)
  unless park
    puts "Park not found: #{park_name}, skipping..."
    next
  end

  feature_columns.each do |col|
    value = row[col]&.strip&.downcase
    next unless value == 'true'

    feature = Feature.find_by(name: col)
    next unless feature

    # 创建关联
    ParkFeature.find_or_create_by!(park: park, feature: feature)
  end
end

puts "Finished creating ParkFeature associations!"

file_path = Rails.root.join('db/Park_Asset_Inventory_20260318.csv')

CSV.foreach(file_path, headers: true) do |row|
  # ===== 拼接 AssetType.name =====
  asset_class = row['Asset Class']&.strip
  asset_type  = row['Asset Type']&.strip

  next if asset_class.blank?

  full_name =
    if asset_type.present? && asset_type != 'N/A'
      "#{asset_class} - #{asset_type}"
    else
      asset_class
    end

  full_name = full_name.upcase.strip

  asset_type_record = AssetType.find_or_create_by!(name: full_name)

  # ===== 找 Park =====
  park = Park.find_by(external_id: row['Park ID'])
  next unless park

  # ===== 创建关联 =====
  ParkAsset.find_or_create_by!(
    park: park,
    asset_type: asset_type_record
  )
end

puts " ParkAssets imported!"