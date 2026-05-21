# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_08_30_061026) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pgcrypto"
  enable_extension "plpgsql"

  create_table "active_storage_attachments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.uuid "record_id", null: false
    t.uuid "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "ad_networks", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name"
    t.string "code"
    t.json "configuration", default: {}
    t.string "callback_url"
    t.string "incoming_click_id_parameter"
    t.string "incoming_publisher_id_parameter"
    t.string "outgoing_bid_rate_parameter"
    t.string "outgoing_publisher_id_parameter"
    t.string "outgoing_click_id_parameter"
    t.json "outgoing_parameters", default: {}
    t.integer "default_bid_rate_cents", default: 0, null: false
    t.string "api_key"
    t.integer "default_attribution_base"
    t.integer "default_pixel_success_rate"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["api_key"], name: "index_ad_networks_on_api_key", unique: true
    t.index ["code"], name: "index_ad_networks_on_code", unique: true
  end

  create_table "admin_users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at", precision: nil
    t.datetime "remember_created_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "role"
    t.uuid "network_id"
    t.index ["email"], name: "index_admin_users_on_email", unique: true
    t.index ["network_id"], name: "index_admin_users_on_network_id"
    t.index ["reset_password_token"], name: "index_admin_users_on_reset_password_token", unique: true
  end

  create_table "admin_users_apps", id: false, force: :cascade do |t|
    t.uuid "admin_user_id", null: false
    t.uuid "app_id", null: false
    t.index ["admin_user_id", "app_id"], name: "index_admin_users_apps_on_admin_user_id_and_app_id"
    t.index ["app_id", "admin_user_id"], name: "index_admin_users_apps_on_app_id_and_admin_user_id"
  end

  create_table "apps", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name"
    t.string "code"
    t.jsonb "description", default: {}
    t.string "banner"
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "url"
    t.string "callback_url"
    t.integer "environment"
    t.integer "subscription_max_inactive_primary"
    t.integer "subscription_max_inactive_secondary"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_apps_on_code", unique: true
    t.index ["email"], name: "index_apps_on_email", unique: true
  end

  create_table "blacklisted_tokens", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "token"
    t.uuid "app_id", null: false
    t.datetime "expire_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_blacklisted_tokens_on_app_id"
  end

  create_table "blacklists", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "app_id"
    t.uuid "customer_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id", "customer_id"], name: "index_blacklists_on_app_id_and_customer_id", unique: true
    t.index ["app_id"], name: "index_blacklists_on_app_id"
    t.index ["customer_id"], name: "index_blacklists_on_customer_id"
  end

  create_table "charges", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.integer "amount_cents", default: 0, null: false
    t.boolean "success", default: false, null: false
    t.uuid "subscription_id"
    t.uuid "package_id"
    t.uuid "network_request_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["network_request_id"], name: "index_charges_on_network_request_id"
    t.index ["package_id"], name: "index_charges_on_package_id"
    t.index ["subscription_id"], name: "index_charges_on_subscription_id"
  end

  create_table "cron_tasks", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name"
    t.string "task"
    t.integer "environment"
    t.string "arguments"
    t.boolean "active", default: true, null: false
    t.integer "frequency", default: 0, null: false
    t.integer "hours", default: [], null: false, array: true
    t.integer "weekly_days", default: [], null: false, array: true
    t.integer "monthly_days", default: [], null: false, array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "customers", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "network_customer_id"
    t.string "masked_network_customer_id"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at", precision: nil
    t.datetime "last_sign_in_at", precision: nil
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.text "notes"
    t.string "browser"
    t.string "os"
    t.string "device"
    t.integer "connection_type", default: 0
    t.uuid "network_id"
    t.string "creatable_type"
    t.uuid "creatable_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["creatable_type", "creatable_id"], name: "index_customers_on_creatable_type_and_creatable_id"
    t.index ["network_customer_id"], name: "index_customers_on_network_customer_id", unique: true
    t.index ["network_id", "network_customer_id"], name: "index_customers_on_network_id_and_network_customer_id", unique: true
    t.index ["network_id"], name: "index_customers_on_network_id"
  end

  create_table "flipper_features", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "key", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_flipper_features_on_key", unique: true
  end

  create_table "flipper_gates", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "feature_key", null: false
    t.string "key", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["feature_key", "key", "value"], name: "index_flipper_gates_on_feature_key_and_key_and_value", unique: true
  end

  create_table "landing_page_statistics", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.integer "customer_status"
    t.integer "event"
    t.string "ip"
    t.string "device"
    t.string "browser"
    t.string "os"
    t.uuid "landing_page_id"
    t.uuid "customer_id"
    t.uuid "network_request_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_landing_page_statistics_on_customer_id"
    t.index ["landing_page_id"], name: "index_landing_page_statistics_on_landing_page_id"
    t.index ["network_request_id"], name: "index_landing_page_statistics_on_network_request_id"
  end

  create_table "landing_pages", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name"
    t.boolean "active", default: false, null: false
    t.string "slug"
    t.string "layout"
    t.jsonb "title", default: {}
    t.jsonb "body", default: {}
    t.jsonb "terms", default: {}
    t.boolean "use_app_banner", default: true, null: false
    t.integer "pixel_success_rate"
    t.boolean "auto_redirect", default: false, null: false
    t.integer "auto_redirect_delay"
    t.integer "subscription_flow"
    t.integer "attribution_base"
    t.integer "bid_rate_cents", default: 0, null: false
    t.uuid "app_id"
    t.uuid "ad_network_id"
    t.uuid "network_id"
    t.uuid "package_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ad_network_id"], name: "index_landing_pages_on_ad_network_id"
    t.index ["app_id"], name: "index_landing_pages_on_app_id"
    t.index ["network_id"], name: "index_landing_pages_on_network_id"
    t.index ["package_id"], name: "index_landing_pages_on_package_id"
    t.index ["slug"], name: "index_landing_pages_on_slug", unique: true
  end

  create_table "network_requests", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "method"
    t.string "url"
    t.integer "request_type"
    t.integer "status"
    t.text "status_details"
    t.integer "trigger"
    t.json "sent_payload", default: {}
    t.json "received_payload", default: {}
    t.uuid "ad_network_id"
    t.uuid "app_id"
    t.uuid "customer_id"
    t.uuid "package_id"
    t.uuid "subscription_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ad_network_id"], name: "index_network_requests_on_ad_network_id"
    t.index ["app_id"], name: "index_network_requests_on_app_id"
    t.index ["customer_id"], name: "index_network_requests_on_customer_id"
    t.index ["package_id"], name: "index_network_requests_on_package_id"
    t.index ["subscription_id"], name: "index_network_requests_on_subscription_id"
  end

  create_table "networks", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.jsonb "name", default: {}
    t.string "code"
    t.text "blacklisted_ips"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_networks_on_code", unique: true
  end

  create_table "packages", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.jsonb "name", default: {}
    t.jsonb "description", default: {}
    t.jsonb "terms", default: {}
    t.string "code"
    t.string "api_package_id_primary"
    t.string "api_package_id_secondary"
    t.integer "price_cents", default: 0, null: false
    t.integer "period"
    t.string "subscribe_sms"
    t.string "renewal_sms"
    t.string "unsubscribe_sms"
    t.uuid "app_id"
    t.uuid "network_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.uuid "fallback_package_id"
    t.index ["app_id"], name: "index_packages_on_app_id"
    t.index ["code"], name: "index_packages_on_code", unique: true
    t.index ["fallback_package_id"], name: "index_packages_on_fallback_package_id"
    t.index ["network_id"], name: "index_packages_on_network_id"
  end

  create_table "pages", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.string "code"
    t.boolean "default", default: false, null: false
    t.uuid "app_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_pages_on_app_id"
    t.index ["code", "app_id"], name: "index_pages_on_code_and_app_id", unique: true
    t.index ["url", "app_id"], name: "index_pages_on_url_and_app_id", unique: true
  end

  create_table "refresh_tokens", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "token"
    t.uuid "app_id", null: false
    t.datetime "expire_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_id"], name: "index_refresh_tokens_on_app_id"
    t.index ["token"], name: "index_refresh_tokens_on_token", unique: true
  end

  create_table "reports", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.date "date"
    t.string "name"
    t.json "data", default: {}
    t.uuid "app_id"
    t.uuid "network_id"
    t.uuid "ad_network_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ad_network_id"], name: "index_reports_on_ad_network_id"
    t.index ["app_id"], name: "index_reports_on_app_id"
    t.index ["network_id"], name: "index_reports_on_network_id"
  end

  create_table "scheduled_jobs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "scheduled_at"
    t.string "job"
    t.integer "environment"
    t.string "arguments", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "settings", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "key"
    t.text "value"
    t.integer "value_type"
    t.boolean "immutable", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_settings_on_key", unique: true
  end

  create_table "subscription_histories", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.integer "status"
    t.string "click_id"
    t.string "publisher_id"
    t.integer "bid_rate_cents", default: 0, null: false
    t.string "subscribable_type"
    t.uuid "subscribable_id"
    t.uuid "subscription_id"
    t.uuid "package_id"
    t.uuid "network_request_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["network_request_id"], name: "index_subscription_histories_on_network_request_id"
    t.index ["package_id"], name: "index_subscription_histories_on_package_id"
    t.index ["status", "created_at", "package_id"], name: "index_subscription_histories_on_status_created_at_package_id"
    t.index ["subscribable_type", "subscribable_id"], name: "index_subscription_histories_on_subscribable"
    t.index ["subscription_id"], name: "index_subscription_histories_on_subscription_id"
  end

  create_table "subscriptions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "last_charge_success_at", precision: nil
    t.datetime "last_charge_failure_at", precision: nil
    t.datetime "last_subscribed_at", precision: nil
    t.integer "status", default: 0
    t.uuid "customer_id"
    t.uuid "package_id"
    t.uuid "last_charged_package_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id", "package_id"], name: "index_subscriptions_on_customer_id_and_package_id", unique: true
    t.index ["customer_id"], name: "index_subscriptions_on_customer_id"
    t.index ["last_charged_package_id"], name: "index_subscriptions_on_last_charged_package_id"
    t.index ["package_id"], name: "index_subscriptions_on_package_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "admin_users", "networks"
  add_foreign_key "blacklisted_tokens", "apps"
  add_foreign_key "blacklists", "apps"
  add_foreign_key "blacklists", "customers"
  add_foreign_key "charges", "network_requests", on_delete: :nullify
  add_foreign_key "charges", "packages"
  add_foreign_key "charges", "subscriptions"
  add_foreign_key "customers", "networks"
  add_foreign_key "landing_page_statistics", "customers"
  add_foreign_key "landing_page_statistics", "landing_pages"
  add_foreign_key "landing_page_statistics", "network_requests", on_delete: :nullify
  add_foreign_key "landing_pages", "ad_networks"
  add_foreign_key "landing_pages", "apps"
  add_foreign_key "landing_pages", "networks"
  add_foreign_key "landing_pages", "packages"
  add_foreign_key "network_requests", "ad_networks"
  add_foreign_key "network_requests", "apps"
  add_foreign_key "network_requests", "customers"
  add_foreign_key "network_requests", "packages"
  add_foreign_key "network_requests", "subscriptions"
  add_foreign_key "packages", "apps"
  add_foreign_key "packages", "networks"
  add_foreign_key "pages", "apps"
  add_foreign_key "refresh_tokens", "apps"
  add_foreign_key "reports", "ad_networks"
  add_foreign_key "reports", "apps"
  add_foreign_key "reports", "networks"
  add_foreign_key "subscription_histories", "network_requests", on_delete: :nullify
  add_foreign_key "subscription_histories", "packages"
  add_foreign_key "subscription_histories", "subscriptions"
  add_foreign_key "subscriptions", "customers"
  add_foreign_key "subscriptions", "packages"
  add_foreign_key "subscriptions", "packages", column: "last_charged_package_id"
end
