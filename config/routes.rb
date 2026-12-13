=begin 
Application route configuration defining all URL paths and their corresponding controller actions -
organizes public routes, authentication, dashboards, and RESTful resources 
=end

Rails.application.routes.draw do
  # Static pages
  root 'home#index'
  get '/about', to: 'about#index'
  get '/search', to: 'search#index'

  # Authentication 
  get 'login',  to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # Dashboards
  get '/admin',       to: 'home#aindex'
  get '/userhome',    to: 'home#uindex'
  get '/your-quotes', to: 'home#your_quotes'

  # Resources
  resources :users
  resources :quotes
  resources :philosophers
  resources :categories
  resources :quote_categories
end
