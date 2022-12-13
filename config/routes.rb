Rails.application.routes.draw do
  resources :wishlists
  resources :lease_relationships
  resources :reviews

  resources :properties do
    collection do
      get "search"
      get "filter"
      get "list"
      post "new"
      get "results"
      post "results"
      post "add_to_wishlist", as: "wishlist_add"
    end
    member do
      get "details"
      delete :delete_file
    end
  end
  resources :properties
  resources :landlords do
    collection do
      get "inquiries"
      post "delete_inquiry", as: "landlord_delete_inquiry"
    end
  end
  resources :students do
    collection do
      get "inquiries"
      get "filter"
      get "profile"
    end
  end
  resources :homepage

  get "signup", to: "users#new"
  post "signup", to: "users#create"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  get "logout", to: "sessions#destroy"
  resources :users, except: [:new]
  get 'static_pages/about'


  root 'homepage#index'
  get "/landlord/reviews", to: "landlords#review", as: "reviews_of_landlord"
  get "/properties/update", to: "properties#update"
  get "/properties/list", to: "properties#list"
  #get "inquiries", to: "landlords#inquiries"
  get "/reviews/landlord", to: "reviews#landlord"
  #post "/landlord_delete_inquiry", to: "landlords#delete_inquiry", as: "landlord_delete_inquiry"
  post "/student_delete_inquiry", to: "students#delete_inquiry", as: "student_delete_inquiry"
end
