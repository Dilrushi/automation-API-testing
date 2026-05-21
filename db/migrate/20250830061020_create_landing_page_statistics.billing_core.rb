# frozen_string_literal: true

# This migration comes from billing_core (originally 20211127063047)
#
# This migration creates the landing_page_statistics table.
#
class CreateLandingPageStatistics < ActiveRecord::Migration[6.1]
  def change
    create_table :landing_page_statistics, id: :uuid do |t|
      t.integer :customer_status
      t.integer :event
      t.string :ip
      t.string :device
      t.string :browser
      t.string :os
      t.references :landing_page, type: :uuid, foreign_key: true
      t.references :customer, type: :uuid, foreign_key: true
      t.uuid :network_request_id

      t.timestamps
    end

    add_foreign_key :landing_page_statistics, :network_requests, on_delete: :nullify
    add_index :landing_page_statistics, :network_request_id
  end
end
