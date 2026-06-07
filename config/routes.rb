Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Home route - points directly to the storefront index
  root "products#index"

  # User Registration (Signup)
  get "signup", to: "users#new"
  post "users", to: "users#create"

  # Sessions (Login / Logout)
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :products
  resources :orders
  resources :favorites, only: [:index, :create, :destroy]
end