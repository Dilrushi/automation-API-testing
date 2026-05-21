#!/usr/bin/env ruby

loop do
  options = {
    '1': 'Stop PostgreSQL service',
    '2': 'Start PostgreSQL service',
    '3': 'Restart PostgreSQL service',
    '4': 'View PostgreSQL service status',
    '21': 'Perform server maintenance',
    '99': 'Exit'
  }

  puts 'Please choose from the following options.'

  options.each do |key, value|
    puts "#{key} : #{value}"
  end

  puts "\nEnter an option:"

  command = gets.chomp
  command_start_description = "*** Start task #{command} : #{options[command.to_sym]} ***"
  command_end_description = "*** Completed task #{command} ***"
  command = command.to_i

  case command
  when 1
    puts command_start_description

    system 'sudo service postgresql stop'

    puts command_end_description

  when 2
    puts command_start_description

    system 'sudo service postgresql start'

    puts command_end_description

  when 3
    puts command_start_description

    system 'sudo service postgresql restart'

    puts command_end_description

  when 4
    puts command_start_description

    system 'sudo service postgresql status'

    puts command_end_description

  when 21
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

  when 99
    break

  else
    puts '*** Unknown command, please try again ***'

  end
end
