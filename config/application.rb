require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module SpreeStarter
  class Application < Rails::Application

    config.to_prepare do
      require_relative "../lib/spree_starter/class_loader"

      # Load application's model / class decorators
      SpreeStarter::ClassLoader.load_files("app/**/*_decorator*.rb")

      # Load application's view overrides
      SpreeStarter::ClassLoader.load_files("app/overrides/*.rb")
    end
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w(assets tasks))

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    config.mission_control.jobs.base_controller_class = "Spree::Admin::BaseController"
  end
end
