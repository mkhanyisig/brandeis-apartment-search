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
        if params[:id].present?
            @landlord = Landlord.find(params[:id])
        elsif @user && !@user.is_student
            @landlord = Landlord.find_by(id: @user.landlord_id)
        end
        reviews = @landlord ? @landlord.reviews : Review.all
        reviews = reviews.includes(:student)
        sort_by = params[:sort_by]
        if sort_by == 'scoreHL'
            reviews = reviews.reorder('score DESC')
        elsif sort_by == 'scoreLH'
            reviews = reviews.reorder('score ASC')
        elsif sort_by == 'dateHL'
            reviews = reviews.reorder('created_at DESC')
        elsif sort_by == 'dateLH'
            reviews = reviews.reorder('created_at ASC')
        end
        @reviews = reviews.paginate(page: params[:page])
    end
    
    def inquiries
        @wishlist = Wishlist.where(is_interested: true).joins(:property).where("properties.landlord_id = ?", @user.landlord_id)
        render 'landlords/inquiry'
    end

    def delete_inquiry
        @wishlist = Wishlist.find(landlord_id: @user.landlord_id)
        @wishlist.update(is_interested: false)
        redirect_to landlords_url, :notice => "Successfully deleted inquiry."
    end


    def profile
        render 'layouts/landlord_profile'
    end
end
