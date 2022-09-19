Rails.application.routes.draw do
  resources :students
  root 'application#hello'
end
