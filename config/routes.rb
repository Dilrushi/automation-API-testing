# frozen_string_literal: true

#
# Defines application routes.
# For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
#
Rails.application.routes.draw do
  mount BillingCore::Engine, at: '/billing_core'

  root 'billing_core/site#home'

  # Devise / ActiveAdmin
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  # API Guard
  api_guard_routes for: :apps

  api_guard_scope 'apps' do
    post 'v1/auth/login', to: 'billing_core/authentication#create'
    delete 'v1/auth/logout', to: 'billing_core/authentication#destroy'
    post 'v1/auth/check_token', to: 'billing_core/authentication#check_token'
    post 'v1/auth/refresh_token', to: 'billing_core/tokens#create'
  end

  # Application
  scope '(:locale)', locale: Regexp.new(I18n.available_locales.map(&:to_s).join('|')) do
    resources :landing_pages, path: '/landing', only: :show do
      member do
        get :subscribe
        post :pin_subscribe_start
        post :pin_subscribe_complete
      end
    end
  end

  namespace :v1 do
    scope :app do
      controller :app do
        post :customer_info
        post :unsubscribe
        post :pin_subscribe_start
        post :pin_subscribe_complete
        get :get_customer
        get :subscribe
        get :header_test
        match :pin_request, via: %i[get post]
        match :pin_verify, via: %i[get post]
      end
    end
  end
end
