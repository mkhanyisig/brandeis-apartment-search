Rails.application.routes.draw do
  resources :wishlists
  resources :lease_relationships
  resources :reviews
  resources :properties
  resources :landlords
  resources :students
  root 'application#hello'
end
