# This migration comes from spree (originally 20230103151034)
require_relative "../../lib/spree_starter/migration_helpers"

class CreateOptionValueTranslations < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_option_value_translations,
      :spree_option_value,
      { presentation: :string },
      unique_index_name: :unique_option_value_id_per_locale
    )
  end
end
