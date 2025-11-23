Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  
    #LOGIN API
 namespace :api do
  namespace :v1 do
    post '/signup', to: 'users#create'
    post '/login', to: 'sessions#create'

    resources :device_tokens, only: [:create, :index]
    resources :broadcast_messages do
      member do
        post :send, action: :send_broadcast
      end
    end
  end
end

  # Defines the root path route ("/")
  # root "posts#index"
end
