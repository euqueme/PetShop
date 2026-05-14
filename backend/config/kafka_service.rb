require 'kafka'

class KafkaService
  def self.client
    @client ||= Kafka.new(
      seed_brokers: [Rails.configuration.kafka_broker],
      logger: Rails.logger,
      ssl_ca_cert_file_path: ENV['KAFKA_SSL_CA_CERT'],
      ssl_client_cert_file_path: ENV['KAFKA_SSL_CLIENT_CERT'],
      ssl_client_cert_key_file_path: ENV['KAFKA_SSL_CLIENT_CERT_KEY']
    )
  end

  def self.produce(topic, message, key = nil)
    producer = client.producer
    producer.produce(message.to_json, topic: topic, key: key)
    producer.deliver_messages
  ensure
    producer&.shutdown
  end

  def self.consumer(topic, group)
    consumer = client.consumer(group_id: group)
    consumer.subscribe(topic)
    consumer
  end
end
