# This migration comes from spree (originally 20220120092821)
require_relative "../../lib/spree_starter/migration_helpers"

class AddMetadataToSpreeTaxRates < ActiveRecord::Migration[5.2]
  include SpreeStarter::MigrationHelpers

  def change
    add_metadata_columns(:spree_tax_rates)
  end
end
