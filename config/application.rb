require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module RailsMonolithicBoilerplate
  class Application < Rails::Application
    config.load_defaults 8.1
    config.api_only = true

    config.time_zone = "UTC"
    config.active_record.schema_format = :ruby

    %w[app/lib app/modules].each do |path|
      full_path = root.join(path)
      config.autoload_paths << full_path
      config.eager_load_paths << full_path
    end

    config.generators do |g|
      g.test_framework :test_unit
      g.system_tests = nil
      g.assets = false
      g.helper = false
    end
  end
end
