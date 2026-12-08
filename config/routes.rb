Rails.application.routes.draw do
  get "bookings/new"
  get "bookings/creat"
  get "bookings/show"
  root "flights#index"

  resources :flights, only: [ :index ]
  resources :bookings, only: [ :new, :create, :show ]
end
