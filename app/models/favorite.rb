class Favorite < ApplicationRecord
  belongs_to :user
  belongs_to :product

  # Prevents duplicate wishlist entries for a single user
  validates :user_id, uniqueness: { scope: :product_id, message: "has already favorited this product" }
end
