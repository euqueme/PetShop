Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :users, only: [:create, :show, :update] do
        collection do
          post :login
        end
      end
      resources :categories, only: [:index, :show, :create, :update, :destroy]
      resources :products, only: [:index, :show, :create, :update, :destroy]
      
      resources :orders, only: [:index, :show, :create] do
        member do
          patch :update_status
        end
      end
    end
  end

  root 'api/v1/products#index'
end
