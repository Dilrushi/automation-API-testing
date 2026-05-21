# frozen_string_literal: true

# This migration comes from billing_core (originally 20210822105645)
#
# This migration creates the landing_pages table.
#
class CreateLandingPages < ActiveRecord::Migration[6.1]
  def change
    create_table :landing_pages, id: :uuid do |t|
      t.string :name
      t.boolean :active, default: false, null: false
      t.string :slug
      t.string :layout
      t.jsonb :title, default: {}
      t.jsonb :body, default: {}
      t.jsonb :terms, default: {}
      t.boolean :use_app_banner, default: true, null: false
      t.integer :pixel_success_rate
      t.boolean :auto_redirect, default: false, null: false
      t.integer :auto_redirect_delay
      t.integer :subscription_flow
      t.integer :attribution_base
      t.monetize :bid_rate, currency: { present: false }
      t.references :app, type: :uuid, foreign_key: true
      t.references :ad_network, type: :uuid, foreign_key: true
      t.references :network, type: :uuid, foreign_key: true
      t.references :package, type: :uuid, foreign_key: true

      t.timestamps

      t.index :slug, unique: true
    end
  end
end
