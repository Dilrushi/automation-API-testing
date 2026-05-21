# frozen_string_literal: true

# This migration comes from billing_core (originally 20200815062026)
#
# This migration creates the customers table.
#
class CreateCustomers < ActiveRecord::Migration[6.0]
  def change
    create_table :customers, id: :uuid do |t|
      t.string :network_customer_id, unique: true
      t.string :masked_network_customer_id, unique: true
      t.integer :sign_in_count, default: 0, null: false
      t.datetime :current_sign_in_at
      t.datetime :last_sign_in_at
      t.string :current_sign_in_ip
      t.string :last_sign_in_ip
      t.text :notes
      t.string :browser
      t.string :os
      t.string :device
      t.integer :connection_type, default: 0
      t.references :network, type: :uuid, foreign_key: true
      t.references :creatable, type: :uuid, polymorphic: true

      t.timestamps

      t.index :network_customer_id, unique: true
      t.index %i[network_id network_customer_id], unique: true
    end
  end
end
