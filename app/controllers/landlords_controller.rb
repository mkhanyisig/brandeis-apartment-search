class LandlordsController < ApplicationController
    def index
        @landlords = Landlord.all
    end
    
    def show
        @landlord = Landlord.find(params[:id])
    end
    
    def new
        @landlord = Landlord.new
    end
    
    def create
        @landlord = Landlord.new(params[:landlord])
        if @landlord.save
        redirect_to @landlord, :notice => "Successfully created landlord."
        else
        render :action => 'new'
        end
    end
    
    def edit
        @landlord = Landlord.find(params[:id])
    end
    
    def update
        @landlord = Landlord.find(params[:id])
        if @landlord.update_attributes(params[:landlord])
        redirect_to @landlord, :notice  => "Successfully updated landlord."
        else
        render :action => 'edit'
        end
    end
    
    def destroy
        @landlord = Landlord.find(params[:id])
        @landlord.destroy
        redirect_to landlords_url, :notice => "Successfully destroyed landlord."
    end

    def review
        @landlord = Landlord.find(params[:id])
        sort_by = params[:sort_by]
        if not sort_by
            @reviews = @landlord.reviews.paginate(page: params[:page])
        elsif sort_by == 'scoreHL'
            @reviews = @landlord.reviews.reorder('score DESC').paginate(page: params[:page])
        elsif sort_by == 'scoreLH'
            @reviews = @landlord.reviews.reorder('score ASC').paginate(page: params[:page])
        elsif sort_by == 'dateHL'
            @reviews = @landlord.reviews.reorder('created_at DESC').paginate(page: params[:page])
        elsif sort_by == 'dateLH'
            @reviews = @landlord.reviews.reorder('created_at ASC').paginate(page: params[:page])    
        end
    end
    
    def inquiries
        @properties = Property.where(landlord_id: params[:landlord_id])
        @properties.each do |property|
            @wishlists = Wishlist.where(property_id: property.id)
            @wishlists = @wishlists.where(is_interested: true)
        end
        render 'layouts/landlord_inquiry'
    end

    def delete_inquiry
        @wishlist = Wishlist.find(params[:wishlist_id])
        @wishlist.update(is_interested: false)
        redirect_to landlords_url, :notice => "Successfully deleted inquiry."
    end
end
