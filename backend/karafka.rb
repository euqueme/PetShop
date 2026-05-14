require 'karafka'

class KarafkaApp < Karafka::App
  setup do |config|
    config.client_id = 'petshop_backend'
    config.kafka = {
      seed_brokers: [ENV.fetch('KAFKA_BROKER', 'localhost:9092')]
    }
  end
end

# Solo bootea si Karafka está habilitado (no durante migraciones)
begin
  Karafka::App.boot! unless Rails.env.test? || $RUNNING_MIGRATION
rescue => e
  Rails.logger.warn("Karafka boot error (ignorado en tareas de DB): #{e.message}")
end
