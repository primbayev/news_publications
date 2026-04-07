Rails.application.routes.draw do
  devise_for :users

  root "home#index"
  get 'home', to: "home#index"

  resources :articles
  get 'all_users', controller: "users", action: :index, as: 'all_users'
  post 'create_user', controller: "users", action: :create, as: 'create_user'
  get 'new_user', controller: "users", action: :new, as: 'new_user'
  get 'edit_user/:id', controller: "users", action: :edit, as: 'edit_user'
  get 'show_user/:id', controller: "users", action: :show, as: 'show_user'
  put 'update_user/:id', controller: "users", action: :update, as: 'update_user'
  delete 'destroy_user/:id', controller: "users", action: :destroy, as: 'destroy_user'
end
