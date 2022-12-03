class LandlordsController < ApplicationController
    include ApplicationHelper
    before_action :check_accessibility_landlord, only: [:inquiries, :delete_inquiry, :profile]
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
        @user = User.find_by(id: session[:user_id])
        @landlord = Landlord.find(@user.landlord_id)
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
        @properties = Property.where(landlord_id: @user.landlord_id)
        @properties.each do |property|
            @wishlists = Wishlist.where(property_id: property.id)
            @wishlists = @wishlists.where(is_interested: true)
        end
        render 'landlords/inquiry'
    end

    def delete_inquiry
        @wishlist = Wishlist.find(landlord_id: @user.landlord_id)
        @wishlist.update(is_interested: false)
        redirect_to landlords_url, :notice => "Successfully deleted inquiry."
    end

    def check_accessibility
        @user = User.find_by(id: session[:user_id])
        if @user
            if !@user.is_student
                @landlord = Landlord.find_by(id: @user.id)
            else
                redirect_to "/login"
                flash.now[:warning] = "You are not a landlord"
            end
        else
            redirect_to "/login"
            flash.now[:warning] = "You are not logged in"
        end
    end

    def profile
        render 'layouts/landlord_profile'
    end
end
