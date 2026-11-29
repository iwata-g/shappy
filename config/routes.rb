Rails.application.routes.draw do
  root "pages#top"

  resources :rooms, only: %i[create show], param: :token

  get "up" => "rails/health#show", as: :rails_health_check
end
