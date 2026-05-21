# frozen_string_literal: true

# This migration comes from billing_core (originally 20240215024626)
#
# This migration creates tables for the flipper-active_record gem.
# It has been copied from the flipper-active_record install generator.
#
class CreateFlipperTables < ActiveRecord::Migration[7.1]
  def up
    create_table :flipper_features, id: :uuid do |t|
      t.string :key, null: false
      t.timestamps null: false
    end
    add_index :flipper_features, :key, unique: true

    create_table :flipper_gates, id: :uuid do |t|
      t.string :feature_key, null: false
      t.string :key, null: false
      t.text :value
      t.timestamps null: false
    end
    add_index :flipper_gates, %i[feature_key key value], unique: true, length: { value: 255 }
  end

  def down
    drop_table :flipper_gates
    drop_table :flipper_features
  end
end
