# frozen_string_literal: true

# This migration comes from billing_core (originally 20200815072312)
#
# This migration creates the subscriptions table.
#
class CreateSubscriptions < ActiveRecord::Migration[6.0]
  def change
    create_table :subscriptions, id: :uuid do |t|
      t.datetime :last_charge_success_at
      t.datetime :last_charge_failure_at
      t.datetime :last_subscribed_at
      t.integer :status, default: 0
      t.references :customer, type: :uuid, foreign_key: true
      t.references :package, type: :uuid, foreign_key: true
      t.references :last_charged_package, type: :uuid, foreign_key: { to_table: 'packages' }

      t.timestamps

      t.index %i[customer_id package_id], unique: true
    end
  end
end
