# frozen_string_literal: true

# This migration comes from billing_core (originally 20210822105738)
#
# This migration creates the network_requests table.
#
class CreateNetworkRequests < ActiveRecord::Migration[6.0]
  def change
    create_table :network_requests, id: :uuid do |t|
      t.string :method
      t.string :url
      t.integer :request_type
      t.integer :status
      t.text :status_details
      t.integer :trigger
      t.json :sent_payload, default: {}
      t.json :received_payload, default: {}
      t.references :ad_network, type: :uuid, foreign_key: true
      t.references :app, type: :uuid, foreign_key: true
      t.references :customer, type: :uuid, foreign_key: true
      t.references :package, type: :uuid, foreign_key: true
      t.references :subscription, type: :uuid, foreign_key: true

      t.timestamps
    end
  end
end
