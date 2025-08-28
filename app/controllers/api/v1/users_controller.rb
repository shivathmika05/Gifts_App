module Api
    module V1
      class WishlistsController < ApplicationController
        before_action :set_user, only: [:index, :create]
   
        # Handles both /users/:user_id/wishlists and /wishlists
        def index
          if @user
            wishlists = @user.wishlists
          else
            wishlists = Wishlist.includes(:user)
          end
   
          render json: wishlists.as_json(include: :user)
        end
   
        # Create wishlist (works only if user_id is provided)
        def create
          if @user.nil?
            return render json: { error: "user_id is required" }, status: :bad_request
          end
   
          wishlist = @user.wishlists.new(wishlist_params)
   
          if wishlist.save
            render json: wishlist.as_json(include: :user), status: :created
          else
            render json: { errors: wishlist.errors.full_messages }, status: :unprocessable_entity
          end
        end
   
        private
   
        def set_user
          @user = User.find(params[:user_id]) if params[:user_id].present?
        end
   
        def wishlist_params
          params.require(:wishlist).permit(:title)
        end
      end
    end
  end
   