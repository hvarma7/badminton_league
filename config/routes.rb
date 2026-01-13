Rails.application.routes.draw do
  root "leaderboard#index"

  resources :players, only: [ :index, :create, :destroy ]
  resources :matches, only: [ :new, :create ]

  get "/leaderboard", to: "leaderboard#index"
end
