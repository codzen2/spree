# This migration comes from spree (originally 20230109084253)
require_relative "../../lib/spree_starter/migration_helpers"

class CreateProductPropertyTranslations < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_product_property_translations,
      :spree_product_property,
      { value: :string },
      unique_index_name: :unique_product_property_id_per_locale
    )
  end
end
