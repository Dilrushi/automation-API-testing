source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

# Read environment variables
gem 'dotenv-rails'

ruby '3.2.2'

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
gem 'rails', '~> 7.2'

# Use postgresql as the database for Active Record
gem 'pg', '>= 0.18', '< 2.0'

# Use Puma as the app server
gem 'puma'

# Transpile app-like JavaScript. Read more: https://github.com/rails/webpacker
gem 'webpacker', '~> 5.4'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.4.2', require: false

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible
gem 'rack-cors'

# Make SOAP requests
gem 'savon', '~> 2.15.1'

# Use sprockets for now
gem 'sprockets-rails'

# Core
# - For development testing:
# gem 'billing_core', path: '../billing-core'
# - For production:
gem 'billing_core', git: 'git@github.com:jam-entertainment/billing-core.git'

# Exception handling
gem 'exception_handler', '~> 0.8.0.0'

# API Administration
# FIXME: Check changes on ArcticAdmin base vs. our fork

# Validate phone numbers
gem 'phony'

# Redis for caching
gem 'hiredis'
gem 'redis'

# Device / browser detection
gem 'device_detector'

group :development, :test do
  # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'byebug', platforms: %i[mri mingw x64_mingw]

  # Run tests
  gem 'rspec-rails'

  # Freeze time
  gem 'timecop'

  # Create dummy records
  gem 'factory_bot_rails'

  # Clean database after tests
  gem 'database_cleaner-active_record'

  # Generate fake values
  gem 'faker'
end

group :development do
  # Spring speeds up development by keeping your application running in the background. Read more: https://github.com/rails/spring
  gem 'spring'
  gem 'spring-watcher-listen', '~> 2.1.0'

  # Development server
  gem 'thin'

  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem 'listen', '~> 3.9'
  gem 'web-console', '>= 3.3.0'

  # Annotate models
  gem 'annotate'

  # Generate ERD diagram of database
  gem 'rails-erd'
  gem 'ruby-graphviz'

  # Error pages
  gem 'better_errors'
  gem 'binding_of_caller'

  # Benchmark run times
  gem 'benchmark'

  # Generate documentation
  gem 'yard'
end

group :development, :rubocop do
  # Rubocop for linting
  gem 'rubocop', require: false
  gem 'rubocop-rails', require: false
end

group :test do
  # Adds support for Capybara system testing and selenium driver
  gem 'capybara', '>= 2.15'
  gem 'selenium-webdriver'

  # Easy installation and use of web drivers to run system tests with browsers
  gem 'webdrivers'

  gem 'simplecov', require: false

  gem 'rails-controller-testing'

  gem 'vcr'
  gem 'webmock'
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
# gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]
