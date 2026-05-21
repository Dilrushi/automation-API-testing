# frozen_string_literal: true

# This migration comes from billing_core (originally 20210723094903)
#
# This migration creates the settings table.
#
class CreateSettings < ActiveRecord::Migration[6.1]
  def change
    create_table :settings, id: :uuid do |t|
      t.string :key
      t.text :value
      t.integer :value_type
      t.boolean :immutable, default: false, null: false

      t.timestamps

      t.index :key, unique: true
    end
  end
end
