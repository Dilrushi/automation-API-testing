# frozen_string_literal: true

# This migration comes from billing_core (originally 20210914154426)
#
# This migration creates the subscription_histories table.
#
class CreateSubscriptionHistories < ActiveRecord::Migration[6.1]
  def change
    create_table :subscription_histories, id: :uuid do |t|
      t.integer :status
      t.string :click_id
      t.string :publisher_id
      t.monetize :bid_rate, currency: { present: false }
      t.references :subscribable, polymorphic: true, type: :uuid
      t.references :subscription, type: :uuid, foreign_key: true
      t.references :package, type: :uuid, foreign_key: true
      t.uuid :network_request_id

      t.timestamps

      t.index %i[status created_at package_id], name: 'index_subscription_histories_on_status_created_at_package_id'
    end

    add_foreign_key :subscription_histories, :network_requests, on_delete: :nullify
    add_index :subscription_histories, :network_request_id
  end
end
