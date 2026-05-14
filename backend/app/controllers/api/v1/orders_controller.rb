module Api
  module V1
    class OrdersController < BaseController
      def index
        orders = Order.recent
        render json: orders, each_serializer: OrderSerializer
      end

      def show
        order = Order.find(params[:id])
        render json: order, serializer: OrderSerializer
      end

      def create
        # Validar que el usuario existe
        user = User.find_by(id: order_params[:user_id])
        unless user
          return render json: { error: 'User not found' }, status: :not_found
        end

        # Calcular total_price antes de crear la orden
        order_items_data = order_params[:order_items_attributes] || []
        total = order_items_data.sum { |item| (item[:price].to_f * item[:quantity].to_i) }

        order = Order.new(order_params)
        order.total_price = total
        order.status = :processing
        
        ActiveRecord::Base.transaction do
          if order.save
            # Verificar stock y reducir para cada item
            order.order_items.each do |item|
              product = item.product
              unless product.reduce_stock(item.quantity)
                raise "Insufficient stock for product #{product.name}"
              end
            end
            
            # Enviar evento a Kafka para procesamiento asincrónico
            KafkaService.produce('orders', {
              event: 'order_created',
              order_id: order.id,
              user_id: order.user_id,
              total_price: order.total_price
            }, order.user_id.to_s)
            
            render json: order, serializer: OrderSerializer, status: :created
          else
            render json: { error: order.errors.full_messages.join(', ') }, status: :unprocessable_entity
          end
        end
      rescue StandardError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end

      def update_status
        order = Order.find(params[:id])
        if order.update(status: params[:status])
          KafkaService.produce('orders', {
            event: 'order_status_updated',
            order_id: order.id,
            status: order.status
          }, order.user_id.to_s)
          render json: order, serializer: OrderSerializer
        else
          render json: { errors: order.errors }, status: :unprocessable_entity
        end
      end

      private

      def order_params
        params.require(:order).permit(:user_id, order_items_attributes: [:product_id, :quantity, :price])
      end
    end
  end
end
