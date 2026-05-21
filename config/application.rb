require_relative 'boot'

require 'rails/all'
require 'billing_core/queue_helper'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module BillingPlatform
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # Set primary key type to UUID by default
    config.generators do |g|
      g.orm :active_record, primary_key_type: :uuid
    end

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    config.time_zone = ENV.fetch('APP_TIME_ZONE', 'Sri Jayawardenepura')

    # Whitelist locales available for the application
    config.i18n.available_locales = ENV.fetch('APP_AVAILABLE_LOCALES', 'en').split

    # Set default locale to something other than :en
    config.i18n.default_locale = ENV.fetch('APP_DEFAULT_LOCALE', 'en').to_sym

    config.exception_handler = {
      # Enable in dev mode
      # dev: true,

      email: ENV.fetch('APP_EMAIL_EXCEPTIONS_TO', nil),

      exceptions: {
        :all => {
          layout: 'billing_core/exception',
          notification: false
        },
        '500' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '501' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '502' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '503' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '504' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '505' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '507' => {
          layout: 'billing_core/exception',
          notification: true
        },
        '510' => {
          layout: 'billing_core/exception',
          notification: true
        }
      }
    }

    # Use mini magick for variant transformations and blob analysis
    config.active_storage.variant_processor = :mini_magick

    config.active_job.default_url_options = { host: ENV.fetch('APP_URL'),
                                              protocol: ENV.fetch('APP_FORCE_SSL') == 'true' ? 'https' : 'http' }

    # Set default queue name
    config.active_job.default_queue_name = BillingCore::QueueHelper.full_queue_name('default')

    # Add a prefix to queue names
    # NOTE: These are disabled alongside Shoryuken.active_job_queue_name_prefixing on the Shoryuken config
    # so that we can dynamically create queue names. This is required to be able to programmatically set a queue
    # for a job to be run on different server than the one triggering it.
    # config.active_job.queue_name_prefix = "#{ENV.fetch('AWS_SQS_QUEUE_PREFIX',
    #                                                    nil)}-#{ENV.fetch('APP_ENV', nil)}-#{Rails.env}"
    # config.active_job.queue_name_delimiter = '-'

    config.active_job.default_url_options = { host: ENV.fetch('APP_URL'),
                                              protocol: ENV.fetch('APP_FORCE_SSL') == 'true' ? 'https' : 'http' }

    # Settings in config/environments/* take precedence over those specified here.
    # Application configuration can go into files in config/initializers
    # -- all .rb files in that directory are automatically loaded after loading
    # the framework and any gems in your application.
    config.x.app.subscription_max_inactive_primary = 30
    config.x.app.subscription_max_inactive_secondary = 30
    config.x.app.branch = `git rev-parse --abbrev-ref HEAD`
    config.x.app.commit = `git rev-parse --short HEAD`
    config.x.app.tag = `git describe --exact-match --tags 2>/dev/null`

    config.x.available_tasks = YAML.load_file('config/available_tasks.yml', symbolize_names: true)
    config.x.available_networks = ENV.fetch('APP_AVAILABLE_NETWORKS', '').split.compact&.map do |n|
      n.strip.downcase
    end
    config.x.available_environments = ENV.fetch('APP_AVAILABLE_ENVIRONMENTS', '').split.compact&.map do |n|
      n.strip.downcase
    end
  end
end
