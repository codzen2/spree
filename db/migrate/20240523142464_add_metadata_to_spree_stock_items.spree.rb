# This migration comes from spree (originally 20220613133029)
require_relative "../../lib/spree_starter/migration_helpers"

class AddMetadataToSpreeStockItems < ActiveRecord::Migration[5.2]
  include SpreeStarter::MigrationHelpers

  def change
    add_metadata_columns(:spree_stock_items)
  end
end
