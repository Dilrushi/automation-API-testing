# This migration comes from billing_core (originally 20240214080016)
class CreateScheduledJobs < ActiveRecord::Migration[7.1]
  def change
    create_table :scheduled_jobs, id: :uuid do |t|
      t.datetime :scheduled_at
      t.string :job
      t.integer :environment
      t.string :arguments, array: true, default: []

      t.timestamps
    end
  end
end
