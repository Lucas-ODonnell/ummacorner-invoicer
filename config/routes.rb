Rails.application.routes.draw do
  root "orders#index"

  resources :customers
  resources :menu_items
  resources :orders do
    member do
      get :invoice
      patch :update_status
    end
  end
end
