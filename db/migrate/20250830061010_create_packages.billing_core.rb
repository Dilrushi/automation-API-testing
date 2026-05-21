# frozen_string_literal: true

# This migration comes from billing_core (originally 20200815072213)
#
# This migration creates the packages table.
#
class CreatePackages < ActiveRecord::Migration[6.0]
  def change
    create_table :packages, id: :uuid do |t|
      t.jsonb :name, default: {}
      t.jsonb :description, default: {}
      t.jsonb :terms, default: {}
      t.string :code
      t.string :api_package_id_primary
      t.string :api_package_id_secondary
      t.monetize :price, currency: { present: false }
      t.integer :period
      t.string :subscribe_sms
      t.string :renewal_sms
      t.string :unsubscribe_sms
      t.references :app, type: :uuid, foreign_key: true
      t.references :network, type: :uuid, foreign_key: true

      t.timestamps

      t.index :code, unique: true
    end

    add_reference :packages, :fallback_package, type: :uuid, index: true
  end
end
