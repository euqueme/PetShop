class ProcessOrderJob
  include Sidekiq::Worker
  sidekiq_options retry: 5, dead: true

  def perform(order_id)
    order = Order.find(order_id)
    
    # Simular procesamiento de pago
    sleep 2
    
    # Marcar como completada
    order.update(status: :completed)
    
    # Enviar notificación por Kafka
    KafkaService.produce('order_notifications', {
      event: 'order_completed',
      order_id: order.id,
      user_id: order.user_id
    }, order.user_id.to_s)
    
    Rails.logger.info("Order #{order_id} processed successfully")
  rescue => e
    Rails.logger.error("Error processing order #{order_id}: #{e.message}")
    raise
  end
end
