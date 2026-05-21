# This migration comes from billing_core (originally 20251009100009)
class RemoveNullConstraintOnSubscriptionHistories < ActiveRecord::Migration[7.2]
  def change
    change_column_null :subscription_histories, :bid_rate_cents, true
  end
end
