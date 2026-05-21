# frozen_string_literal: true

# This migration comes from billing_core (originally 20200810011513)
#
# This migration enables UUID support on Postgres.
#
class EnableUuid < ActiveRecord::Migration[6.0]
  def change
    enable_extension 'pgcrypto'
  end
end
