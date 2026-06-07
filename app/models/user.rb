class User < ApplicationRecord
  has_secure_password

  # Associations
  has_many :orders, dependent: :destroy
  has_many :favorites, dependent: :destroy
  # This allows us to call `user.favorite_products` to quickly see their wishlist!
  has_many :favorite_products, through: :favorites, source: :product

  # Validations
  validates :email, presence: true, uniqueness: true
end