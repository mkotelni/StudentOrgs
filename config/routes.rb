Rails.application.routes.draw do
  root "clubs#index"
  resources :students
  resources :clubs
  resources :memberships, only: [:create, :destroy, :edit, :update]
end
