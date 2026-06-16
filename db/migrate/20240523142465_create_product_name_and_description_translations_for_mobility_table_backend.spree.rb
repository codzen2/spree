# This migration comes from spree (originally 20220706112554)
require_relative "../../lib/spree_starter/migration_helpers"

class CreateProductNameAndDescriptionTranslationsForMobilityTableBackend < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_product_translations,
      :spree_product,
      { name: :string, description: :text },
      unique_index_name: :unique_product_id_per_locale
    )
  end
end
