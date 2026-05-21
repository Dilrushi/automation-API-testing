# Use this file to easily define all of your cron jobs.
#
# It's helpful, but not entirely necessary to understand cron before proceeding.
# http://en.wikipedia.org/wiki/Cron

# Example:
#
# set :output, "/path/to/my/cron_log.log"
#
# every 2.hours do
#   command "/usr/bin/some_great_command"
#   runner "MyModel.some_method"
#   rake "some:great:rake:task"
# end
#
# every 4.days do
#   runner "AnotherModel.prune_old_records"
# end

# Learn more: http://github.com/javan/whenever

# Makes Rails.root as well as other environment specific Rails.application.config values available
require File.expand_path(File.dirname(__FILE__) + '/environment')

CronTask.active.for_environment(ENV.fetch('APP_ENV').to_sym).each do |job|
  case job.frequency

  when 'daily'
    every 1.day, at: job.run_times do
      rake job.generate_task
    end

  when 'weekly'
    every job.run_week_days, at: job.run_times do
      rake job.generate_task
    end

  when 'monthly'
    # We can use valid Chronic gem friendly syntax here.
    # See https://github.com/javan/whenever/issues/13#issuecomment-18869
    job.monthly_days.each do |day|
      job.run_times.each do |time|
        every 1.month, at: "#{day} January at #{time}" do
          rake job.generate_task
        end
      end
    end
  end
end

# Update cron tab every 30 minutes
every 30.minutes do
  rake 'update_crontab'
end
