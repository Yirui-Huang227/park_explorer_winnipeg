class ParkAsset < ApplicationRecord
  belongs_to :park
  belongs_to :asset_type
end
