Rails.application.routes.draw do
#トップ
root 'types#index'
# 診断に関するルート
  resources :types, only: [:index] do
    collection do
      get 'question' # 質問を表示する画面 (types/question)
      post 'result'  # 診断結果を計算して表示するアクション
    end
  end

  # ゲストログイン用のルート（Devise導入済みの場合）
  #devise_scope :user do
   # post 'users/guest_sign_in', to: 'users/sessions#guest_sign_in'
  #end


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
