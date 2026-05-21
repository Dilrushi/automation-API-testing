# frozen_string_literal: true

# This migration comes from billing_core (originally 20200813051643)
#
# This migration creates the pages table.
#
class CreatePages < ActiveRecord::Migration[6.0]
  def change
    create_table :pages, id: :uuid do |t|
      t.string :name
      t.string :url
      t.string :code
      t.boolean :default, default: false, null: false
      t.references :app, type: :uuid, null: false, foreign_key: true

      t.timestamps

      t.index %i[url app_id], unique: true
      t.index %i[code app_id], unique: true
    end
  end
end
