Rails.application.routes.draw do
  root "lists#show"
  resources :ideas, only: :create

  get "status" => "status#show"
  get "up" => "rails/health#show", as: :rails_health_check
end
