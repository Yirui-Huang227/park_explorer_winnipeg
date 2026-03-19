class Park < ApplicationRecord
  has_many :park_features
  has_many :features, through: :park_features

  has_many :park_assets
  has_many :asset_types, through: :park_assets

  validates :park_name, presence: true, uniqueness: true
end
