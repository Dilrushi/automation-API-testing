# frozen_string_literal: true

# This migration comes from billing_core (originally 20240330202142)
#
# This migration creates the blacklists table.
#
class CreateBlacklists < ActiveRecord::Migration[7.1]
  def change
    create_table :blacklists, id: :uuid do |t|
      t.references :app, type: :uuid, foreign_key: true
      t.references :customer, type: :uuid, foreign_key: true

      t.index %i[app_id customer_id], unique: true

      t.timestamps
    end
  end
end
