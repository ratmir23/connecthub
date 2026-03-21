Rails.application.routes.draw do
  devise_for :users
  root "pages#home"
  resources :users, only: [ :index, :show ] do
    collection do
      get :search    # /users/search?q=ратмир
    end
  end
  resources :posts do
    resources :comments, only: [ :create, :destroy ]
    resources :likes,    only: [ :create, :destroy ]
  end
  resources :relationships, only: [ :create, :destroy ]
end
