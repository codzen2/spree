# This migration comes from spree (originally 20210915064321)
require_relative "../../lib/spree_starter/migration_helpers"

class AddMetadataToSpreeOrders < ActiveRecord::Migration[5.2]
  include SpreeStarter::MigrationHelpers

  def change
    add_metadata_columns(:spree_orders)
  end
end
