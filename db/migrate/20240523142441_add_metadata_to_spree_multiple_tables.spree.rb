# This migration comes from spree (originally 20210915064329)
require_relative "../../lib/spree_starter/migration_helpers"

class AddMetadataToSpreeMultipleTables < ActiveRecord::Migration[5.2]
  include SpreeStarter::MigrationHelpers

  def change
    add_metadata_columns(
      :spree_assets,
      :spree_option_types,
      :spree_option_values,
      :spree_properties,
      :spree_promotions,
      :spree_payment_methods,
      :spree_shipping_methods,
      :spree_prototypes,
      :spree_refunds,
      :spree_customer_returns,
      :spree_users,
      :spree_addresses,
      :spree_credit_cards,
      :spree_store_credits
    )
  end
end
