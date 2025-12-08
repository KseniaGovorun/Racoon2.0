Rails.application.routes.draw do
  devise_for :users, only: [ :sessions, :registrations ], controllers: {
    registrations: "users/registrations", sessions: "users/sessions"
  }

  devise_scope :user do
    unauthenticated :user do
      root to: "public_tweets#index", as: :unauthenticated_root
    end
  end

  resources :users, only: [:index]

  resources :tweets do
    post "retweet", on: :member
    resources :likes, only: [:create, :destroy]
  end
  get "error", to: "tweets#error"

  resources :public_tweets, only: [ :index ]

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  post '/ai_generate', to: 'ai_generator#generate'
  get '/ai_modal/new', to: 'ai_generator#new', as: :new_ai_modal
end
