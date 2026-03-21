class AssetTypesController < ApplicationController
  def index
    @asset_types = AssetType.all
  end

  def show
  @asset_type = AssetType.find(params[:id])

  @park_assets = @asset_type
                    .park_assets
                    .includes(:park)
                    .page(params[:page])
                    .per(10)
  end
end
