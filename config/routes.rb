Rails.application.routes.draw do
  get 'static_pages/listings-student'
  get 'static_pages/property-overview'
  resources :lease_relationships
  resources :reviews
  resources :properties
  resources :landlords
  resources :students
  root 'application#hello'
end
