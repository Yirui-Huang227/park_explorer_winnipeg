class ParksController < ApplicationController
  def index
    @parks = Park.page(params[:page]).per(10)
    # Search
    @parks = @parks.where("park_name LIKE ?", "%#{params[:q]}%") if params[:q].present?

    # neighbourhood
    @parks = @parks.where(neighbourhood: params[:neighbourhood]) if params[:neighbourhood].present?

    # Asset Types
    if params[:asset_type_ids].present?
      @parks = @parks.joins(:asset_types)
                    .where(asset_types: { id: params[:asset_type_ids] })
                    .distinct
    end

    # Feature
    if params[:feature_id].present?
      @parks = @parks.joins(:features)
                    .where(features: { id: params[:feature_id] })
    end
  end

  def show
    @park = Park.find(params[:id])
  end
end
