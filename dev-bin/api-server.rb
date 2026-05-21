#!/usr/bin/env ruby

loop do
  options = {
    # Repository and service related
    '1': 'Update current branch, install, migrate and precompile assets',
    '2': 'Switch release branches, update, install, migrate and precompile assets',
    '3': 'Update code only',
    '4': 'Stop Shoryuken service',
    '5': 'Start Shoryuken service',
    '6': 'Restart Shoryuken service',
    '7': 'View Shoryuken service status',
    '8': 'Stop Nginx service',
    '9': 'Start Nginx service',
    '10': 'Restart Nginx service',
    '11': 'View Nginx service status',
    '12': 'Stop Puma service',
    '13': 'Start Puma service',
    '14': 'Restart Puma service',
    '15': 'View Puma service status',
    '16': 'Stop Sidekiq service',
    '17': 'Start Sidekiq service',
    '18': 'Restart Sidekiq service',
    '19': 'View Sidekiq service status',

    # Debugging & maintenance
    '20': 'Tail production log file',
    '21': 'Clear cache',
    '22': 'Rails console',
    '23': 'Perform server maintenance',
    '24': 'Clear old logs',

    # Other
    '31': 'Start maintenance mode',
    '32': 'End maintenance mode',
    '33': 'Update docs repository',
    '99': 'Exit'
  }

  current_release = `git -C /var/www/app/ rev-parse --abbrev-ref HEAD`

  puts "Current release #{current_release}"
  puts "\nPlease choose from the following options."

  options.each do |key, value|
    puts "#{key} : #{value}"
  end

  puts "\nEnter an option:"

  command = gets.chomp
  command_start_description = "*** Start task #{command} : #{options[command.to_sym]} ***"
  command_end_description = "*** Completed task #{command} ***"
  command = command.to_i
  app_path = '/var/www/app'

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
      system 'sudo service puma restart'

      puts '* Restarting Shoryuken service *'
      system 'sudo service shoryuken restart'

      puts '* Restarting Sidekiq service *'
      system 'sudo service sidekiq restart'
    end

    puts command_end_description

  when 2
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      puts '* Starting to pull from remote repository *'
      system 'git stash'
      system 'git fetch'

      puts 'Please enter release branch - release/*'

      branch = gets.chomp

      system "git checkout release/#{branch}"

      system 'git pull'

      puts '* Updating gem dependencies *'
      system 'bundle install'

      puts '* Running migrations *'
      system 'RAILS_ENV=production bundle exec rake db:migrate'

      puts '* Precompiling assets *'
      system 'RAILS_ENV=production bundle exec rake assets:precompile'

      puts '* Restarting Puma service *'
      system 'sudo service puma restart'

      puts '* Restarting Shoryuken service *'
      system 'sudo service shoryuken restart'

      puts '* Restarting Sidekiq service *'
      system 'sudo service sidekiq restart'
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

    system 'sudo service shoryuken stop'

    puts command_end_description

  when 5
    puts command_start_description

    system 'sudo service shoryuken start'

    puts command_end_description

  when 6
    puts command_start_description

    system 'sudo service shoryuken restart'

    puts command_end_description

  when 7
    puts command_start_description

    system 'sudo service shoryuken status'

    puts command_end_description

  when 8
    puts command_start_description

    system 'sudo service nginx stop'

    puts command_end_description

  when 9
    puts command_start_description

    system 'sudo service nginx start'

    puts command_end_description

  when 10
    puts command_start_description

    system 'sudo service nginx restart'

    puts command_end_description

  when 11
    puts command_start_description

    system 'sudo service nginx status'

    puts command_end_description

  when 12
    puts command_start_description

    system 'sudo service puma stop'

    puts command_end_description

  when 13
    puts command_start_description

    system 'sudo service puma start'

    puts command_end_description

  when 14
    puts command_start_description

    system 'sudo service puma restart'

    puts command_end_description

  when 15
    puts command_start_description

    system 'sudo service puma status'

    puts command_end_description

  when 16
    puts command_start_description

    system 'sudo service sidekiq stop'

    puts command_end_description

  when 17
    puts command_start_description

    system 'sudo service sidekiq start'

    puts command_end_description

  when 18
    puts command_start_description

    system 'sudo service sidekiq restart'

    puts command_end_description

  when 19
    puts command_start_description

    system 'sudo service sidekiq status'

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

  when 31
    puts command_start_description

    puts '* Enabling maintenance page *'
    system 'sudo ln -s /etc/nginx/sites-available/maintenance.conf /etc/nginx/sites-enabled/maintenance.conf'
    system 'sudo rm /etc/nginx/sites-enabled/app.conf'

    puts '* Restarting Nginx service *'
    system 'sudo service nginx restart'

    puts command_end_description

  when 32
    puts command_start_description

    puts '* Disabling maintenance page *'
    system 'sudo ln -s /etc/nginx/sites-available/app.conf /etc/nginx/sites-enabled/app.conf'
    system 'sudo rm /etc/nginx/sites-enabled/maintenance.conf'

    puts '* Restarting Nginx service *'
    system 'sudo service nginx restart'

    puts command_end_description

  when 33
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
