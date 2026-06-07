class FavoritesController < ApplicationController
  # Force user to log in before interacting with wishlists
  before_action :require_user

  # Show the logged-in user's personalized wishlist
  def index
    @favorite_products = current_user.favorite_products
  end

  # Add an item to the wishlist
  def create
    @product = Product.find(params[:product_id])
    @favorite = current_user.favorites.build(product: @product)

    if @favorite.save
      redirect_to product_path(@product), notice: "Added to your wishlist!"
    else
      redirect_to product_path(@product), alert: "Unable to add item to wishlist."
    end
  end

  # Remove an item from the wishlist
  def destroy
    # Using current_user ensures they can only find and delete their OWN entries
    @favorite = current_user.favorites.find(params[:id])
    @favorite.destroy
    
    redirect_back_or_to root_path, notice: "Removed from your wishlist."
  end
end