Rails.application.routes.draw do
  # deviseのユーザー認証機能
  devise_for :users

  # トップページの設定
  root 'beans#index'

  # beans（投稿）に関するルーティング
  resources :beans do
    # collection do ... end は、投稿全体に対するルーティング
    collection do
      get 'ranking'
    end
    # resources :comments は、個々の投稿に対するルーてぃんぐ
    resources :comments, only: [:create]
  end


  resources :diagnoses, only: [:new, :create, :show]
  
  
  # 以下はRailsデフォルトのルーティング
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end 
