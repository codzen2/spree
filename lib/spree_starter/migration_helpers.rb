# frozen_string_literal: true

module SpreeStarter
  module MigrationHelpers
    # Adds public_metadata and private_metadata JSON columns to one or more tables.
    # Prefers jsonb when supported (PostgreSQL), falls back to json (SQLite/MySQL).
    #
    #   add_metadata_columns(:spree_orders)
    #   add_metadata_columns(:spree_taxons, :spree_taxonomies)
    #
    def add_metadata_columns(*table_names)
      table_names.each do |table_name|
        change_table table_name do |t|
          column_type = t.respond_to?(:jsonb) ? :jsonb : :json
          add_column table_name, :public_metadata, column_type
          add_column table_name, :private_metadata, column_type
        end
      end
    end

    # Creates a translation table with the standard Spree pattern:
    #   - checks if the table already exists (idempotent for globalize → mobility upgrades)
    #   - removes the old single-column foreign-key index if present
    #   - creates the table with locale + foreign key + timestamps
    #   - adds a locale index and a unique compound index on [foreign_key, locale]
    #
    #   create_translation_table(
    #     :spree_option_type_translations,
    #     :spree_option_type,
    #     { presentation: :string },
    #     unique_index_name: :unique_option_type_id_per_locale
    #   )
    #
    def create_translation_table(table_name, parent_ref, translated_attrs = {}, unique_index_name: nil)
      fk_column = :"#{parent_ref}_id"
      locale_index  = :"index_#{table_name}_on_locale"
      unique_index  = unique_index_name || :"index_#{table_name}_on_#{parent_ref}_id_locale"

      if ActiveRecord::Base.connection.table_exists?(table_name)
        if ActiveRecord::Migration.connection.index_exists?(table_name, fk_column)
          remove_index table_name, column: fk_column, if_exists: true
        end
      else
        create_table table_name do |t|
          translated_attrs.each do |attr_name, attr_type|
            t.column attr_name, attr_type
          end

          t.string  :locale, null: false
          t.references parent_ref, null: false, foreign_key: true, index: false
          t.timestamps null: false
        end

        add_index table_name, :locale, name: locale_index
      end

      add_index table_name, [fk_column, :locale], name: unique_index, unique: true
    end
  end
end
