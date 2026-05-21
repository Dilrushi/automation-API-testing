# frozen_string_literal: true

#
# This migration removes the fallback_package column from the packages table.
#
class RemoveFallbackPackageFromPackages < ActiveRecord::Migration[7.2]
  def change
    remove_reference :packages, :fallback_package, index: true
  end
end
