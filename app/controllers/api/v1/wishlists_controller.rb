module Api::V1
    class WishlistsController < ApplicationController
      before_action :set_user
      before_action :set_wishlist, only: %i[show update destroy]
  
      def index
        render json: @user.wishlists, include: :items
      end
  
      def show
        render json: @wishlist, include: :items
      end
  
      def create
        wl = @user.wishlists.new(wishlist_params)
        if wl.save
          render json: wl, status: :created
        else
          render json: { errors: wl.errors.full_messages }, status: :unprocessable_entity
        end
      end
  
      def update
        if @wishlist.update(wishlist_params)
          render json: @wishlist
        else
          render json: { errors: @wishlist.errors.full_messages }, status: :unprocessable_entity
        end
      end
  
      def destroy
        @wishlist.destroy
        head :no_content
      end
  
      private
  
      def set_user
        @user = User.find(params[:user_id])
      end
  
      def set_wishlist
        @wishlist = @user.wishlists.find(params[:id])
      end
  
      def wishlist_params
        params.require(:wishlist).permit(:title)
      end
    end
  end
  