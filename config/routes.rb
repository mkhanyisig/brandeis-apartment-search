Rails.application.routes.draw do
  resources :lease_relationships
  resources :reviews

  resources :properties do
    collection do
      get "search"
      post "do_search"
    end


    member do
      get "details"
    end
  end
  resource :properties
  resources :landlords
  resources :students
  root 'application#hello'
end
