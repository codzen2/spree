# frozen_string_literal: true

module SpreeStarter
  module ClassLoader
    # Loads Ruby files matching a glob pattern, using +require+ when classes are
    # cached (production) and +load+ otherwise (development) so changes are
    # picked up without a server restart.
    #
    #   SpreeStarter::ClassLoader.load_files("app/**/*_decorator*.rb")
    #   SpreeStarter::ClassLoader.load_files("app/overrides/*.rb")
    #
    def self.load_files(glob_pattern, root: File.expand_path("../../..", __FILE__))
      Dir.glob(File.join(root, glob_pattern)) do |file|
        if Rails.configuration.cache_classes
          require file
        else
          load file
        end
      end
    end
  end
end
