# This migration comes from spree (originally 20220718100743)
require_relative "../../lib/spree_starter/migration_helpers"

class CreateSpreeTaxonNameAndDescriptionTranslationsForMobilityTableBackend < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_taxon_translations,
      :spree_taxon,
      { name: :string, description: :text },
      unique_index_name: :index_spree_taxon_translations_on_spree_taxon_id_and_locale
    )
  end
end
