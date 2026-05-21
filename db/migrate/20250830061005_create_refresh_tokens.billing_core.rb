# frozen_string_literal: true

# This migration comes from billing_core (originally 20200810011804)
#
# This migration creates the refresh_tokens table.
#
class CreateRefreshTokens < ActiveRecord::Migration[6.0]
  def change
    create_table :refresh_tokens, id: :uuid do |t|
      t.string :token
      t.references :app, type: :uuid, null: false, foreign_key: true
      t.datetime :expire_at

      t.timestamps

      t.index :token, unique: true
    end
  end
end
