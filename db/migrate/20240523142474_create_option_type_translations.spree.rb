# This migration comes from spree (originally 20230103144439)
require_relative "../../lib/spree_starter/migration_helpers"

class CreateOptionTypeTranslations < ActiveRecord::Migration[6.1]
  include SpreeStarter::MigrationHelpers

  def change
    create_translation_table(
      :spree_option_type_translations,
      :spree_option_type,
      { presentation: :string },
      unique_index_name: :unique_option_type_id_per_locale
    )
  end
end
