# Clear out any existing records to guarantee a fresh starting state
puts "Cleaning out old data..."
Favorite.destroy_all
Order.destroy_all
Product.destroy_all
User.destroy_all

puts "Creating mock users..."
# Create regular customer accounts
user1 = User.create!(email: "alice@example.com", password: "password123", password_confirmation: "password123", admin: false)
user2 = User.create!(email: "bob@example.com", password: "password123", password_confirmation: "password123", admin: false)

# Create an administrator account
admin_user = User.create!(email: "cole@test.com", password: "1234", password_confirmation: "1234", admin: true)

puts "Creating initial inventory items..."
prod1 = Product.create!(name: "Wireless Headphones", description: "Premium over-ear headphones with active noise cancellation and up to 30 hours of battery life.", price: 149.99)
prod2 = Product.create!(name: "Mechanical Keyboard", description: "Tactile RGB mechanical keyboard equipped with custom clicky blue switches and durable keycaps.", price: 89.50)
prod3 = Product.create!(name: "Smart Fitness Watch", description: "Waterproof exercise tracker highlighting built-in GPS, continuous heart-rate monitoring, and sleep analysis.", price: 199.00)
prod4 = Product.create!(name: "Ergonomic Office Chair", description: "High-back mesh workspace chair offering premium lumbar support, adjustable armrests, and recline settings.", price: 245.00)
prod5 = Product.create!(name: "Portable Power Bank", description: "Ultra-compact 20,000mAh external battery packs fast-charging USB-C compatibility for all devices.", price: 34.95)

puts "Seeding mock wishlist favorites..."
# Alice favorites the Headphones and the Power Bank
Favorite.create!(user: user1, product: prod1)
Favorite.create!(user: user1, product: prod5)

# Bob favorites the Mechanical Keyboard and the Fitness Watch
Favorite.create!(user: user2, product: prod2)
Favorite.create!(user: user2, product: prod3)

puts "Database successfully seeded!"
puts "----------------------------------------"
puts "Login Account Details for Testing:"
puts "Customer 1: alice@example.com (password: password123)"
puts "Customer 2: bob@example.com (password: password123)"
puts "Admin User: admin@example.com (password: adminpassword)"
puts "----------------------------------------"