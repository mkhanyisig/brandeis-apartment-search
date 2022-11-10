Rails.application.routes.draw do
  resources :lease_relationships
  # resources :reviews
  resources :properties
  resources :landlords
  resources :students
  root 'application#hello'

  get "/landlord/reviews", to: "landlords#review"
end
