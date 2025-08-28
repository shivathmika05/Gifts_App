Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
    
      resources :users do
        resources :wishlists do
          resources :items
        end
      end
 
     
      resources :wishlists, only: [:index]
 
  
      resources :items, only: [:index]
    end
  end
end