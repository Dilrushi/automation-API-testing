# frozen_string_literal: true

# This migration comes from billing_core (originally 20220120052041)
#
# This migration creates the reports table.
#
class CreateReports < ActiveRecord::Migration[6.1]
  def change
    create_table :reports, id: :uuid do |t|
      t.date :date
      t.string :name
      t.json :data, default: {}
      t.references :app, type: :uuid, foreign_key: true
      t.references :network, type: :uuid, foreign_key: true
      t.references :ad_network, type: :uuid, foreign_key: true

      t.timestamps
    end
  end
end
