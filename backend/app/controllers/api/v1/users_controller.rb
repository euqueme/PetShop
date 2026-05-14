module Api
  module V1
    class UsersController < BaseController
      def login
        email = params[:email]
        password = params[:password]

        user = User.find_by(email: email)
        
        if user && user.authenticate(password)
          render json: user, serializer: UserSerializer, status: :ok
        else
          render json: { error: 'Invalid email or password' }, status: :unauthorized
        end
      end

      def create
        user = User.new(user_params)
        if user.save
          render json: user, serializer: UserSerializer, status: :created
        else
          render json: { errors: user.errors }, status: :unprocessable_entity
        end
      end

      def show
        user = User.find(params[:id])
        render json: user, serializer: UserSerializer
      end

      def update
        user = User.find(params[:id])
        if user.update(user_params)
          render json: user, serializer: UserSerializer
        else
          render json: { errors: user.errors }, status: :unprocessable_entity
        end
      end

      private

      def user_params
        params.require(:user).permit(:email, :name, :password, :password_confirmation, :role)
      end
    end
  end
end
