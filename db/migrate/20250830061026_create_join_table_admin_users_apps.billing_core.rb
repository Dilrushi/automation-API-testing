# frozen_string_literal: true

# This migration comes from billing_core (originally 20240924104552)
#
# This migration creates the join table for admin_users and apps.
#
class CreateJoinTableAdminUsersApps < ActiveRecord::Migration[7.2]
  def change
    create_join_table :admin_users, :apps, column_options: { type: :uuid } do |t|
      t.index %i[admin_user_id app_id]
      t.index %i[app_id admin_user_id]
    end
  end
end
