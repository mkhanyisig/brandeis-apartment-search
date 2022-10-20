Rails.application.routes.draw do
  get "/property_listings", to: "properties#index"
  resources :lease_relationships
  resources :reviews
  resources :properties
  resources :landlords
  resources :students
  root 'application#hello'
end
