class AddIsInterestedToWishlist < ActiveRecord::Migration[7.0]
  def change
    add_column :wishlists, :is_interested, :boolean
  end
end
