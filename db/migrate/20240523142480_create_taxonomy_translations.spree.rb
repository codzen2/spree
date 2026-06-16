# This migration comes from spree (originally 20230117115531)
require_relative "../../lib/spree_starter/migration_helpers"

class CreateTaxonomyTranslations < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_taxonomy_translations,
      :spree_taxonomy,
      { name: :string },
      unique_index_name: :index_spree_taxonomy_translations_on_spree_taxonomy_id_locale
    )
  end
end
