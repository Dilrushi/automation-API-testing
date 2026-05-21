# frozen_string_literal: true

# This migration comes from billing_core (originally 20200810011657)
#
# This migration creates the apps table.
#
class CreateApps < ActiveRecord::Migration[6.0]
  def change
    create_table :apps, id: :uuid do |t|
      t.string :name
      t.string :code
      t.jsonb :description, default: {}
      t.string :banner
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :url
      t.string :callback_url
      t.integer :environment
      t.integer :subscription_max_inactive_primary
      t.integer :subscription_max_inactive_secondary

      t.timestamps

      t.index :email, unique: true
      t.index :code, unique: true
    end
  end
end
