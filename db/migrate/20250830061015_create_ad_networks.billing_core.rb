# frozen_string_literal: true

# This migration comes from billing_core (originally 20210822105638)
#
# This migration creates the ad_networks table.
#
class CreateAdNetworks < ActiveRecord::Migration[6.1]
  def change
    create_table :ad_networks, id: :uuid do |t|
      t.string :name
      t.string :code
      t.json :configuration, default: {}
      t.string :callback_url
      t.string :incoming_click_id_parameter
      t.string :incoming_publisher_id_parameter
      t.string :outgoing_bid_rate_parameter
      t.string :outgoing_publisher_id_parameter
      t.string :outgoing_click_id_parameter
      t.json :outgoing_parameters, default: {}
      t.monetize :default_bid_rate, currency: { present: false }
      t.string :api_key
      t.integer :default_attribution_base
      t.integer :default_pixel_success_rate
      t.text :notes

      t.index :code, unique: true
      t.index :api_key, unique: true

      t.timestamps
    end
  end
end
