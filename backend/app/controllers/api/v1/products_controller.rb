module Api
  module V1
    class ProductsController < BaseController
      def index
        products = Product.all
        render json: products, each_serializer: ProductSerializer
      end

      def show
        product = Product.find(params[:id])
        render json: product, serializer: ProductSerializer
      end

      def create
        product = Product.new(product_params)
        if product.save
          KafkaService.produce('product_events', { event: 'product_created', product_id: product.id })
          render json: product, serializer: ProductSerializer, status: :created
        else
          render json: { errors: product.errors }, status: :unprocessable_entity
        end
      end

      def update
        product = Product.find(params[:id])
        if product.update(product_params)
          KafkaService.produce('product_events', { event: 'product_updated', product_id: product.id })
          render json: product, serializer: ProductSerializer
        else
          render json: { errors: product.errors }, status: :unprocessable_entity
        end
      end

      def destroy
        product = Product.find(params[:id])
        product.destroy
        KafkaService.produce('product_events', { event: 'product_deleted', product_id: product.id })
        head :no_content
      end

      private

      def product_params
        params.require(:product).permit(:name, :description, :price, :stock, :category_id)
      end
    end
  end
end
