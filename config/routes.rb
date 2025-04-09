Rails.application.routes.draw do
  devise_for :users
  resources :projects do
    resources :tickets do
      post :assign, on: :member
    end
    resources :comments, only: [:create, :destroy]
    member do
      post :assign_engineer
      post :unassign_engineer
      patch :update_status
    end
  end
  root 'projects#index'
end