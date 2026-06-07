class ProductsController < ApplicationController
  # Display all products on the storefront, filtered by a search query if present
  def index
    if params[:search].present?
      # This performs a case-insensitive SQL search matching any part of the name
      @products = Product.where("LOWER(name) LIKE ?", "%#{params[:search].downcase}%")
    else
      @products = Product.all
    end
  end

  # Display a single product's detail page
  def show
    @product = Product.find(params[:id])
  end
end