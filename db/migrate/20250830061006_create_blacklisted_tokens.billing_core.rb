# frozen_string_literal: true

# This migration comes from billing_core (originally 20200810011940)
#
# This migration creates the blacklisted_tokens table.
#
class CreateBlacklistedTokens < ActiveRecord::Migration[6.0]
  def change
    create_table :blacklisted_tokens, id: :uuid do |t|
      t.string :token
      t.references :app, type: :uuid, null: false, foreign_key: true
      t.datetime :expire_at

      t.timestamps
    end
  end
end
