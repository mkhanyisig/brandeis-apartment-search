Rails.application.routes.draw do
  resources :wishlists
  resources :lease_relationships
  # resources :reviews
  resources :properties
  resources :landlords
  resources :students
  root 'application#hello'

  get "/reviews/landlord", to: "reviews#landlord"
  get "/inquiries", to: "landlords#inquiries"
end
