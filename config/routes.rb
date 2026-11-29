Rails.application.routes.draw do
  root "pages#top"

  resources :rooms, only: %i[create show], param: :token do
    resources :videos, only: %i[create]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
