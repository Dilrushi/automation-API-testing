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

    # Debugging & maintenance
    '20': 'Tail production log file',
    '21': 'Clear cache',
    '22': 'Rails console',
    '23': 'Perform server maintenance',
    '24': 'Clear old logs',

    # Other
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

      puts '* Restarting Shoryuken service *'
      system 'sudo service shoryuken restart'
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

      puts '* Restarting Shoryuken service *'
      system 'sudo service shoryuken restart'
    end

    puts "*** Completed task #{command} ***"

  when 3
    puts command_start_description

    puts '* Changing to the app directory *'

    Dir.chdir app_path do
      puts '* Starting to pull from remote repository *'
      system 'git stash'
      system 'git pull'
    end

    puts '* Restarting Shoryuken service *'
    system 'sudo service shoryuken restart'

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
      system 'sudo truncate -s 0 log/shoryuken.*'
    end

    puts command_end_description

  when 99
    break

  else
    puts '*** Unknown command, please try again ***'

  end
end
