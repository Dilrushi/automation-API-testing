# frozen_string_literal: true

require 'faker'

FactoryBot.define do
  factory :subscription do
    association :customer
    association :package
  end

  factory :customer do
    sequence(:network_customer_id) { |n| "network_customer_id#{n}" }
  end

  factory :subscription_history

  factory :ad_network

  factory :network do
    sequence(:name) { |n| "Network #{n}" }
    sequence(:code) { |n| "network_#{n}" }
  end

  factory :network_request

  factory :package

  factory :landing_page

  factory :app do
    sequence(:name) { |n| "App #{n}" }
    sequence(:email) { |n| "app#{n}@example.com" }
    sequence(:code) { |n| "app_#{n}" }
    password { 'password123' }
    url { 'https://example.com' }
    callback_url { 'https://example.com/callback' }
    description { 'Sample application description' }
    login_url { 'https://example.com/login' }
  end

  factory :report do
    sequence(:name) { |n| "report_#{n}" }
    date { Date.current }
    data do
      {
        impressions: rand(1000),
        clicks: rand(100),
        revenue: rand(100.0..1000.0).round(2)
      }
    end
  end

  factory :charge
end
