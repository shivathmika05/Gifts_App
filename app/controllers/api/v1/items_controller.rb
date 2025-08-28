module Api::V1
    class ItemsController < ApplicationController
      before_action :set_wishlist, if: -> { params[:wishlist_id].present? }
      before_action :set_item, only: %i[show update destroy]
   
     
      def index
        if @wishlist
          render json: @wishlist.items
        else
          items = Item.includes(wishlist: :user).all
          render json: items.as_json(
            include: {
              wishlist: {
                include: :user
              }
            }
          )
        end
      end
   
   
      def show
        render json: @item
      end
   
   
      def create
        item = @wishlist.items.new(item_params)
        if item.save
          render json: item, status: :created
        else
          render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
        end
      end
   
  d
      def update
        if @item.update(item_params)
          render json: @item
        else
          render json: { errors: @item.errors.full_messages }, status: :unprocessable_entity
        end
      end
   
      
      def destroy
        @item.destroy
        head :no_content
      end
   
      private
   
      def set_wishlist
        @wishlist = Wishlist.find(params[:wishlist_id])
      end
   
      def set_item
        @item = @wishlist.items.find(params[:id]) if @wishlist
      end
   
      def item_params
        params.require(:item).permit(:name, :price, :link, :purchased)
      end
    end
  end