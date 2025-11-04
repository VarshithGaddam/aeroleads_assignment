Rails.application.routes.draw do
  root 'articles#index'
  
  resources :articles, only: [:index, :show, :new, :create] do
    collection do
      post :generate_bulk
      post :ai_generate
    end
  end
  
  get 'blog' => 'articles#index'
  get 'blog/:id' => 'articles#show'
  
  get 'up' => 'rails/health#show', as: :rails_health_check
end
