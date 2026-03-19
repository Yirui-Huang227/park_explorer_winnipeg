class AssetType < ApplicationRecord
  has_many :park_assets
  has_many :parks, through: :park_assets

  validates :name, presence: true, uniqueness: true
end
