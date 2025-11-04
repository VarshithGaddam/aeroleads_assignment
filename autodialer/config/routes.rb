Rails.application.routes.draw do
  root 'calls#index'
  
  resources :calls, only: [:index, :create] do
    collection do
      post :ai_command
      get :logs
    end
  end
  
  get 'up' => 'rails/health#show', as: :rails_health_check
end
