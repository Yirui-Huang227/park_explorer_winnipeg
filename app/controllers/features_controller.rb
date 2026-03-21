class FeaturesController < ApplicationController
  def index
    @features = Feature.all
  end

  def show
    @feature = Feature.find(params[:id])

    @park_features = @feature
                      .park_features
                      .includes(:park)
                      .page(params[:page])
                      .per(10)
  end
end
