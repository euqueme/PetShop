class KafkaOrderConsumerJob
  include Sidekiq::Worker
  sidekiq_options retry: 5

  def perform
    consumer = KafkaService.consumer('orders', 'order-consumer-group')
    
    consumer.each_message do |message|
      begin
        event = JSON.parse(message.value)
        
        case event['event']
        when 'order_created'
          handle_order_created(event)
        when 'order_status_updated'
          handle_order_status_updated(event)
        end
      rescue => e
        Rails.logger.error("Error processing Kafka message: #{e.message}")
      end
    end
  rescue => e
    Rails.logger.error("Error in KafkaOrderConsumerJob: #{e.message}")
  ensure
    consumer&.stop
  end

  private

  def handle_order_created(event)
    # Procesar la orden creada
    order = Order.find(event['order_id'])
    ProcessOrderJob.perform_async(order.id)
  end

  def handle_order_status_updated(event)
    # Registrar cambio de estado
    Rails.logger.info("Order #{event['order_id']} status updated to #{event['status']}")
  end
end
