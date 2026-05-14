require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module PetShopBackend
  class Application < Rails::Application
    config.load_defaults 7.0
    
    # Kafka configuration
    config.kafka_broker = ENV['KAFKA_BROKER'] || 'localhost:9092'
    
    # Enable API-only mode
    config.api_only = true
  end
end
