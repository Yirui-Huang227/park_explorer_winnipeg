class ParksController < ApplicationController
  def index
    @parks = Park.page(params[:page]).per(10)
    @parks = @parks.where("park_name ILIKE ?", "%#{params[:q]}%") if params[:q].present?
    @parks = @parks.where(neighbourhood: params[:neighbourhood]) if params[:neighbourhood].present?
  end

  def show
    @park = Park.find(params[:id])
  end
end
