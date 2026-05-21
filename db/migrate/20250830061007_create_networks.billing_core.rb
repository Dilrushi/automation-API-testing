# frozen_string_literal: true

# This migration comes from billing_core (originally 20200810012003)
#
# This migration creates the networks table.
#
class CreateNetworks < ActiveRecord::Migration[6.0]
  def change
    create_table :networks, id: :uuid do |t|
      t.jsonb :name, default: {}
      t.string :code
      t.text :blacklisted_ips

      t.timestamps

      t.index :code, unique: true
    end
  end
end
