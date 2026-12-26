require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "action_mailer/railtie"
require "action_dispatch/railtie"
require "sprockets/railtie"

Bundler.require(*Rails.groups)
require "warp_engine"

module HostApp
  class Application < Rails::Application
    config.load_defaults 8.1

    config.time_zone = "UTC"
    config.active_record.default_timezone = :utc

    config.hosts.clear

    config.x.image_container_path = ENV.fetch("IMAGE_CONTAINER_PATH", "/images")
  end
end
