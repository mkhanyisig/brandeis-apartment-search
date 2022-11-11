class PropertiesController < ApplicationController
    before_action :set_property, only: %i[:show, :edit, :update, :destroy]
    def index
        @properties = Property.all
    end

    def results
        @properties = Property.where("rent_per_month < ? AND number_of_rooms < ? AND number_of_bathrooms < ?", params[:Max_Price], params[:Rooms], params[:Bathrooms])
    end
    
    def show
        @property = Property.find(params[:id])
    end

    def list
        @properties = Property.find(params[:landlord_id])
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
        if @property.update(property_params)
        redirect_to @property
        else
        render 'edit'
        end
    end
    
    def destroy
        @property = Property.find(params[:id])
        @property.destroy
        redirect_to properties_path
    end

    private 

    def property_params
        params.permit(:address, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :distance_from_campus_walking, :distance_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :is_utilities_included, :is_furnished, :additional_info)
    end

end
