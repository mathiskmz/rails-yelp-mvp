class RestaurantsController < ApplicationController
  def home
  end

  def index
    @restaurants = Restaurant.all
  end

  def new
    @restaurant = Restaurant.new
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)
    if @restaurant.save
      redirect_to restaurant_path(@restaurant)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @restaurant = Restaurant.find(params[:id])
    # @review = Review.find_by(restaurant_id: params[:id])
  end

  private
  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :category)
  end
end
