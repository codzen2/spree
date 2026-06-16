# This migration comes from spree (originally 20230109105943)
require_relative "../../lib/spree_starter/migration_helpers"

class CreatePropertyTranslations < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_property_translations,
      :spree_property,
      { presentation: :string },
      unique_index_name: :unique_property_id_per_locale
    )
  end
end
