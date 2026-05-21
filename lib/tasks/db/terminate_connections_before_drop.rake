# frozen_string_literal: true

namespace :db do
  desc 'Force disconnect all connections to the database before drop'
  task terminate_connections: :environment do
    # Only works on development
    next unless Rails.env.development?

    config = ActiveRecord::Base.connection_db_config.configuration_hash
    db_name = config[:database]

    sql = <<~SQL.squish
      SELECT pg_terminate_backend(pid)
      FROM pg_stat_activity
      WHERE datname='#{db_name}'
        AND pid <> pg_backend_pid();
    SQL

    ActiveRecord::Base.establish_connection(config.merge(database: 'postgres'))
    ActiveRecord::Base.connection.execute(sql)

    puts "Terminated all connections to #{db_name}"
  end

  Rake::Task['db:drop'].enhance(['db:terminate_connections'])
end
