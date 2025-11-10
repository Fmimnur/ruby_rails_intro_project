Rails.application.routes.draw do
  root "pages#home"

  get "about", to: "pages#about"

  resources :leagues, only: [ :index, :show ]
  resources :teams, only: [ :index, :show ]
  resources :matches, only: [ :index, :show ]

  get "search", to: "matches#search"
end
