Rails.application.routes.draw do
  get "sessions/new"
  get "home/top"
  root "home#top"

  resources :users, only: [:new, :create, :show]

  get "experts/new", to: "users#new_expert", as: "new_expert"
  post "experts", to: "users#create_expert"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  post "guest_login", to: "sessions#guest_general"
  post "expert_guest_login", to: "sessions#guest_expert"
  post "admin_guest_login", to: "sessions#guest_admin"
  delete "logout", to: "sessions#destroy"
  
  resources :questions, only: [:index, :show, :new, :create, :edit, :update, :destroy] do
    resources :answers, only: [:create, :destroy]
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
