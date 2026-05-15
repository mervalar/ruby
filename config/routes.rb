Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  resources :characters do
    member do
      get :dashboard
      patch :equip
      patch :unequip
      patch :distribute_points
    end
  end

  resources :quests, only: [:index, :show] do
    member do
      post :start
    end
  end

  resources :character_quests, only: [] do
    member do
      get :step
      post :answer_riddle
      post :complete_step
      post :claim_reward
    end
  end

  get "inventory/:character_id", to: "inventory#index", as: :inventory

  resources :combat, only: [:show] do
    member do
      post :attack
    end
  end

  namespace :admin do
    root "dashboard#index"
    resources :quests do
      resources :quest_steps, shallow: true do
        resource :riddle, only: [:new, :create, :edit, :update, :destroy]
        resource :npc, only: [:new, :create, :edit, :update, :destroy]
      end
    end
    resources :equipment
    resources :npcs
    resources :users
    resources :game_sessions
  end

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
