class User < ApplicationRecord
        has_many :wishlists, dependent: :destroy
        validates :name, :email, presence: true
        validates :email, uniqueness: true
      end
      
