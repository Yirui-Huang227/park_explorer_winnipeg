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

ParkAsset.destroy_all
AssetType.destroy_all


require 'csv'
require 'parallel'


file_path = Rails.root.join('db/Park_Asset_Inventory_20260318.csv')

CSV.foreach(file_path, headers: true) do |row|
  # ===== 拼接 AssetType.name =====
  full_name = row['Asset Class']&.strip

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