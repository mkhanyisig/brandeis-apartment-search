Rails.application.routes.draw do
  resources :landlords
  resources :students
  root 'application#hello'
end
