Rails.application.routes.draw do
  get 'static_pages/about'
  resources :wishlists
  resources :lease_relationships
  resources :reviews

  resources :properties do
    collection do
      get "search"
      get "filter"
      get "results"
      post "results"
    end


    member do
      get "details"
    end
  end
  resources :properties
  resources :landlords
  resources :students
  root 'application#hello'

  get "/reviews/landlord", to: "reviews#landlord"
  get "/inquiries", to: "landlords#inquiries"
  post "/delete_inquiry", to: "landlords#delete_inquiry", as: "delete_inquiry"
end
