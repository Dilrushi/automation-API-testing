# frozen_string_literal: true

# This migration comes from billing_core (originally 20200905182742)
#
# This migration adds additional fields to the admin_users table such as user role.
#
class AddAdditionalFieldsToAdminUsers < ActiveRecord::Migration[6.0]
  def change
    add_column :admin_users, :role, :integer
    add_reference :admin_users, :network, type: :uuid, foreign_key: true
  end
end
