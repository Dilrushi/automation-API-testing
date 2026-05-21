#!/usr/bin/env ruby
# frozen_string_literal: true

def grey_text(text)
  "\e[37m#{text}\e[0m"
end

def red_text(text)
  "\e[31m#{text}\e[0m"
end

def cyan_text(text)
  "\e[36m#{text}\e[0m"
end

def task_text(number, task)
  "#{cyan_text(number)}: #{task}"
end

app_path = '/var/www/app'

loop do
  options = {
    # Repository and service related
    '1': 'Update current branch, install, migrate and precompile assets',
    '2': 'Switch branches, update, install, migrate and precompile assets',
    '3': 'Update code only',

    # Shoryuken
    '4': 'Shoryuken - Stop service',
    '5': 'Shoryuken - Start service',
    '6': 'Shoryuken - Restart service',
    '7': 'Shoryuken - View service status',

    # Nginx
    '8': 'Nginx - Stop service',
    '9': 'Nginx - Start service',
    '10': 'Nginx - Restart service',
    '11': 'Nginx - View service status',

    # Puma
    '12': 'Puma - Stop service',
    '13': 'Puma - Start service',
    '14': 'Puma - Restart service',
    '15': 'Puma - View service status',

    # Sidekiq
    '16': 'Sidekiq - Stop service',
    '17': 'Sidekiq - Start service',
    '18': 'Sidekiq - Restart service',
    '19': 'Sidekiq - View service status',

    # Debugging & maintenance
    '20': 'Tail production log file',
    '21': 'Clear cache',
    '22': 'Rails console',
    '23': 'Perform server maintenance',
    '24': 'Clear old logs',
    '25': 'Edit .env file',
    '26': 'Start maintenance mode',
    '27': 'End maintenance mode',

    # Other
    '30': 'Update docs repository',
    '99': 'Exit'
  }

  current_branch = `git -C #{app_path}/ rev-parse --abbrev-ref HEAD | tr -d '\n'`
  current_commit = `git -C #{app_path}/ rev-parse HEAD | tr -d '\n'`

  puts grey_text('--- APP TASK MENU ---')
  puts grey_text("Current branch: #{current_branch}, commit: #{current_commit}")
  puts grey_text('Please choose from the following options:')
  puts "\n"

  options.each do |key, value|
    puts task_text(key, value)
  end

  puts "\n"
  puts grey_text('Enter an option:')

  command = gets.chomp
  command_start_description = "*** Starting task #{command}: #{options[command.to_sym]} ***"
  command_end_description = "*** Completed task #{command}: #{options[command.to_sym]} ***"
  command = command.to_i

  case command
  when 1
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      puts '* Starting to pull from remote repository *'
      system 'git stash'
      system 'git pull'

      puts '* Updating gem dependencies *'
      system 'bundle install'

      puts '* Running migrations *'
      system 'RAILS_ENV=production bundle exec rake db:migrate'

      puts '* Precompiling assets *'
      system 'RAILS_ENV=production bundle exec rake assets:precompile'

      puts '* Restarting Puma service *'
      system 'sudo systemctl restart puma'

      puts '* Restarting Shoryuken service *'
      system 'sudo systemctl restart shoryuken'

      puts '* Restarting Sidekiq service *'
      system 'sudo systemctl restart sidekiq'
    end

    puts command_end_description

  when 2
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      puts '* Starting to pull from remote repository *'
      system 'git stash'
      system 'git fetch'

      puts 'Please enter branch - e.g feature/test-feature'

      branch = gets.chomp

      system "git checkout #{branch}"

      system 'git pull'

      puts '* Updating gem dependencies *'
      system 'bundle install'

      puts '* Running migrations *'
      system 'RAILS_ENV=production bundle exec rake db:migrate'

      puts '* Precompiling assets *'
      system 'RAILS_ENV=production bundle exec rake assets:precompile'

      puts '* Restarting Puma service *'
      system 'sudo systemctl restart puma'

      puts '* Restarting Shoryuken service *'
      system 'sudo systemctl restart shoryuken'

      puts '* Restarting Sidekiq service *'
      system 'sudo systemctl restart sidekiq'
    end

    puts command_end_description

  when 3
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      puts '* Starting to pull from remote repository *'
      system 'git stash'
      system 'git pull'
    end

    puts command_end_description

  when 4
    puts command_start_description

    system 'sudo systemctl stop shoryuken'

    puts command_end_description

  when 5
    puts command_start_description

    system 'sudo systemctl start shoryuken'

    puts command_end_description

  when 6
    puts command_start_description

    system 'sudo systemctl restart shoryuken'

    puts command_end_description

  when 7
    puts command_start_description

    system 'sudo systemctl status shoryuken --no-pager'

    puts command_end_description

  when 8
    puts command_start_description

    system 'sudo systemctl stop nginx'

    puts command_end_description

  when 9
    puts command_start_description

    system 'sudo systemctl start nginx'

    puts command_end_description

  when 10
    puts command_start_description

    system 'sudo systemctl restart nginx'

    puts command_end_description

  when 11
    puts command_start_description

    system 'sudo systemctl status nginx --no-pager'

    puts command_end_description

  when 12
    puts command_start_description

    system 'sudo systemctl stop puma'

    puts command_end_description

  when 13
    puts command_start_description

    system 'sudo systemctl start puma'

    puts command_end_description

  when 14
    puts command_start_description

    system 'sudo systemctl restart puma'

    puts command_end_description

  when 15
    puts command_start_description

    system 'sudo systemctl status puma --no-pager'

    puts command_end_description

  when 16
    puts command_start_description

    system 'sudo systemctl stop sidekiq'

    puts command_end_description

  when 17
    puts command_start_description

    system 'sudo systemctl start sidekiq'

    puts command_end_description

  when 18
    puts command_start_description

    system 'sudo systemctl restart sidekiq'

    puts command_end_description

  when 19
    puts command_start_description

    system 'sudo systemctl status sidekiq --no-pager'

    puts command_end_description

  when 20
    puts command_start_description

    system "tail -f #{app_path}/log/production.log"

    puts command_end_description
    break

  when 21
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      puts '* Clearing cache *'
      system 'RAILS_ENV=production bundle exec rake tmp:cache:clear'

      puts '* Clearing Redis cache *'
      system 'RAILS_ENV=production bundle exec rake cache:clear'
    end

    puts command_end_description

  when 22
    puts command_start_description

    Dir.chdir app_path do
      system 'RAILS_ENV=production bundle exec rails console'
    end

    puts command_end_description

  when 23
    puts command_start_description

    puts '* Updating packages *'
    system 'sudo apt-get update && sudo apt-get upgrade -y'

    puts '* Cleaning up packages *'
    system 'sudo apt-get autoremove -y && sudo apt-get autoclean'

    puts '* Cleaning up journals *'
    system 'sudo journalctl --vacuum-time=1d'

    puts '* Cleaning up snaps *'
    system 'sudo ./remove-snaps.sh'

    puts command_end_description

  when 24
    puts command_start_description

    Dir.chdir app_path do
      system 'sudo truncate -s 0 log/nginx.* log/shoryuken.* log/puma.* log/sidekiq.*'
    end

    puts command_end_description

  when 25
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      system 'sudo nano .env'
    end

    puts command_end_description

  when 26
    puts command_start_description

    puts '* Enabling maintenance page *'
    system 'sudo ln -s /etc/nginx/sites-available/maintenance.conf /etc/nginx/sites-enabled/maintenance.conf'
    system 'sudo rm /etc/nginx/sites-enabled/app.conf'

    puts '* Reloading Nginx service *'
    system 'sudo systemctl reload nginx'

    puts command_end_description

  when 27
    puts command_start_description

    puts '* Disabling maintenance page *'
    system 'sudo ln -s /etc/nginx/sites-available/app.conf /etc/nginx/sites-enabled/app.conf'
    system 'sudo rm /etc/nginx/sites-enabled/maintenance.conf'

    puts '* Reloading Nginx service *'
    system 'sudo systemctl reload nginx'

    puts command_end_description

  when 30
    puts command_start_description

    puts '* Changing to the docs directory *'

    Dir.chdir '/var/www/docs' do
      puts '* Starting to pull from remote repository *'
      system 'git stash'
      system 'git pull'
    end

    puts command_end_description

  when 99
    break

  else
    puts '*** Unknown command, please try again ***'

  end
end
