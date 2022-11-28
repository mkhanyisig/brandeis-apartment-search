class PropertiesController < ApplicationController
    include ApplicationHelper
    #before_action :set_property, only: %i[:show, :destroy]
    before_action :check_accessibility_landlord, only: [:create]
    before_action :check_accessibility_student, only: [:add_to_wishlist]
    def index
        @properties = Property.all
    end

    def results
        @properties = Property.where("rent_per_month <= ?", "#{params[:Max_Price]}")
        @properties = @properties.where("number_of_rooms <= ?", "#{params[:Rooms]}")
        @properties = @properties.where("number_of_bathrooms <= ?", "#{params[:Bathrooms]}")
        @properties = @properties.where("max_occupancy <= ?", "#{params[:max_occupancy]}")
        @properties = @properties.where("is_undergrad_allowed = ?", "#{params[:is_undergrad_allowed]}")
        @properties = @properties.where("is_graduate_allowed = ?", "#{params[:is_graduate_allowed]}")
        @properties = @properties.where("time_from_campus_walking <= ?", "#{params[:time_from_campus_walking]}")
        @properties = @properties.where("time_from_campus_driving <= ?", "#{params[:time_from_campus_driving]}")
        @properties = @properties.where("has_garage_parking = ?", "#{params[:has_garage_parking]}")
        @properties = @properties.where("has_onstreet_parking = ?", "#{params[:has_onstreet_parking]}")
        @properties = @properties.where("in_unit_laundry = ?", "#{params[:in_unit_laundry]}")
        @properties = @properties.where("is_pet_allowed = ?", "#{params[:is_pet_allowed]}")
        @properties = @properties.where("is_utilities_included = ?", "#{params[:is_utilities_included]}")
        @properties = @properties.where("is_furnished = ?", "#{params[:is_furnished]}")
    end
    
    def show
        @property = Property.find(params[:id])
    end

    def list
        @landlord = Landlord.find(params[:landlord_id])
        @properties = @landlord.properties
    end 

    def new
        @property = Property.new
    end
    
    def create
        @property = Property.new(property_params)
        respond_to do |format|
            if @property.save
                format.html { redirect_to @property, notice: 'Property was successfully created.' }
                format.json { render :show, status: :created, location: @property }
            else
                format.html { render :create }
                format.json { render json: @property.errors, status: :unprocessable_entity }
            end
        end
    end 
    
    def edit
        @property = Property.find(params[:id])
    end
    
    def update
        @property = Property.find(params[:id])
        respond_to do |format|
        if @property.update(property_params_update)
            format.html { redirect_to @property, notice: 'Property was successfully updated.' }
            format.json { render :show, status: :ok, location: @property }
        else
            format.html { render :edit }
            format.json { render json: @property.errors, status: :unprocessable_entity }
        end
    end
    end
    
    def add_to_wishlist
        @wishlist = Wishlist.new(property_id: params[:property_id])
        @wishlist.student_id = @user.student_id
        @wishlist.is_interested = true
        if @wishlist.save
            redirect_to '/students/inquiries'
            flash[:success] = "Property added to wishlist"
        else
            redirect_to '/students/inquiries'
            flash[:danger] = "Property already added to wishlist"
        end
    end

    def destroy
        @property = Property.find(params[:id])
        @property.destroy
        puts("Property deleted")
        flash[:success] = "Property deleted"
        redirect_to "/properties"
    end

    private 

    def property_params
        params.permit(:address, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :distance_from_campus_walking, :distance_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :is_utilities_included, :is_furnished, :additional_info)
    end

    def property_params_update
        params.require(:property).permit(:address, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :distance_from_campus_walking, :distance_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :is_utilities_included, :is_furnished, :additional_info)
    end



end
