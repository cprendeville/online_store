# Online Store from class with Wishlist/Favorites Extension

## Project Description
This is a Ruby on Rails web application built to fulfill the requirements of Assignment #2 for CSEN 164. The application represents a functional e-commerce storefront utilizing the Rails Model-View-Controller architecture, custom session authentication, strict user authorization parameters, and an integrated product search engine.

## Main Features Included
* **User Authentication:** Complete registration, secure login, and logout tracking built cleanly with `bcrypt` and `has_secure_password`.
* **Custom Global Navigation:** Persisted navigation bar updating dynamically based on current user session states.
* **Product Catalog & Detail Mapping:** Indexing view for all products paired with a separate specialized item details view page.
* **Product Search Engine:** An ActiveRecord search functionality targeting item names using case-insensitive SQL query filters.
* **Personalized Wishlist Dashboard:** A full join-table application utilizing many-to-many associations allowing logged-in accounts to cleanly favorite or remove items.
* **Data Authorization Scopes:** Data policies preventing unauthenticated viewing or unauthorized modification of a user's distinct wishlist data records.

## Models and Associations
* **User:** Handles authentication attributes (`email`, `password_digest`). 
    * `has_many :orders, dependent: :destroy`
    * `has_many :favorites, dependent: :destroy`
    * `has_many :favorite_products, through: :favorites, source: :product`
* **Product:** Tracks individual storefront items (`name`, `description`, `price`).
    * `has_many :favorites, dependent: :destroy`
    * `has_many :favorited_by, through: :favorites, source: :user`
* **Favorite (Join Model):** Links user identities directly to specific inventory records (`user_id`, `product_id`).
    * `belongs_to :user`
    * `belongs_to :product`
* **Order:** Logs transaction items linked securely to placing user accounts (`user_id`, `total_price`, `status`).
    * `belongs_to :user`

## How to Run the Application Locally
1.  Clone this repository to your machine.
2.  Navigate into the project folder and install dependencies:
    ```bash
    bundle install
    ```
3.  Set up and seed the database matching mock entries:
    ```bash
    rails db:migrate
    rails db:seed
    ```
4.  Launch your local Puma server:
    ```bash
    rails server
    ```
5.  Open your browser and navigate to `http://localhost:3000`

## How to Log In as a Sample User
You can log into the local or live environment using the following mock accounts generated inside the seed engine:
* **Customer 1:** `alice@example.com` (Password: `password123`)
* **Customer 2:** `bob@example.com` (Password: `password123`)
* **Admin User:** `admin@example.com` (Password: `adminpassword`)