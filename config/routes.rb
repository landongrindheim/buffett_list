Rails.application.routes.draw do
  root "status#show"

  get "up" => "rails/health#show", as: :rails_health_check
end
