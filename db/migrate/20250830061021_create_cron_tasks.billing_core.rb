# frozen_string_literal: true

# This migration comes from billing_core (originally 20220109091230)
#
# This migration creates the cron_tasks table.
#
class CreateCronTasks < ActiveRecord::Migration[6.1]
  def change
    create_table :cron_tasks, id: :uuid do |t|
      t.string :name
      t.string :task
      t.integer :environment
      t.string :arguments
      t.boolean :active, default: true, null: false
      t.integer :frequency, default: 0, null: false
      t.integer :hours, array: true, default: [], null: false
      t.integer :weekly_days, array: true, default: [], null: false
      t.integer :monthly_days, array: true, default: [], null: false

      t.timestamps
    end
  end
end
