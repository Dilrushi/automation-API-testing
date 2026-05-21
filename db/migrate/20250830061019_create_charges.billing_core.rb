# frozen_string_literal: true

# This migration comes from billing_core (originally 20211112191716)
#
# This migration creates the charges table.
#
class CreateCharges < ActiveRecord::Migration[6.1]
  def change
    create_table :charges, id: :uuid do |t|
      t.monetize :amount, currency: { present: false }
      t.boolean :success, default: false, null: false
      t.references :subscription, type: :uuid, foreign_key: true
      t.references :package, type: :uuid, foreign_key: true
      t.uuid :network_request_id

      t.timestamps
    end

    add_foreign_key :charges, :network_requests, on_delete: :nullify
    add_index :charges, :network_request_id
  end
end
