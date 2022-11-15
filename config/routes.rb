Rails.application.routes.draw do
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
  resources :landlords do
    collection do
      get "inquiries"
    end
  end
  resources :students
  root "properties#index"

  get "/landlord/reviews", to: "landlords#review", as: "reviews_of_landlord"
  get "/reviews/landlord", to: "reviews#landlord"
  post "/landlord_delete_inquiry", to: "landlords#delete_inquiry", as: "delete_inquiry"
end
