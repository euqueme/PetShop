module Api
  module V1
    class CategoriesController < BaseController
      def index
        categories = Category.all
        render json: categories, each_serializer: CategorySerializer
      end

      def show
        category = Category.find(params[:id])
        render json: category, serializer: CategorySerializer
      end

      def create
        category = Category.new(category_params)
        if category.save
          render json: category, serializer: CategorySerializer, status: :created
        else
          render json: { errors: category.errors }, status: :unprocessable_entity
        end
      end

      def update
        category = Category.find(params[:id])
        if category.update(category_params)
          render json: category, serializer: CategorySerializer
        else
          render json: { errors: category.errors }, status: :unprocessable_entity
        end
      end

      def destroy
        category = Category.find(params[:id])
        category.destroy
        head :no_content
      end

      private

      def category_params
        params.require(:category).permit(:name, :description)
      end
    end
  end
end
