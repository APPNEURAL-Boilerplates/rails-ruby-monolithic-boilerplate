Rails.application.routes.draw do
  get "/", to: "root/root#index"
  get "/health", to: "health/health#show"

  scope "/api/v1" do
    get "/health", to: "health/health#show"
    resources :users, controller: "users/users", only: %i[index show create update destroy]

    match "/health", to: "application#method_not_allowed", via: :all
    match "/users", to: "application#method_not_allowed", via: :all
    match "/users/:id", to: "application#method_not_allowed", via: :all
  end

  match "/", to: "application#method_not_allowed", via: :all
  match "/health", to: "application#method_not_allowed", via: :all
  match "*unmatched", to: "application#route_not_found", via: :all
end
