Rails.application.routes.draw do
  # get "reviews/new"
  # get "reviews/create"
  # get "reviews/index"
  # get "reviews/show"
  # get "reviews/destroy"
  # get "reviews/update"
  # get "reviews/edit"
  # get "restaurants/index"
  # get "restaurants/new"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  
  # root "restaurants#home"
  # get "restaurants", to: "restaurants#index"
  # get "restaurants/show/:id", to: "restaurants#show", as: "restaurant"
  # get "restaurants/new", to: "restaurants#new"
  # post "restaurants", to: "restaurants#create"
  # get "restaurants/show/:id/reviews/new", to: "reviews#new"

  resources :restaurants, only: [ :new, :index, :show, :create ] do
    resources :reviews, only: [ :new, :create ]
  end
end
