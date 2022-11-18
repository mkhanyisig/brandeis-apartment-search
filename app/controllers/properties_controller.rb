class PropertiesController < ApplicationController
    def index()
        @properties = Property.all
    end

    def results()
        @properties = Property.where("rent_per_month < ? AND number_of_rooms < ? AND number_of_bathrooms < ?", params[:Max_Price], params[:Rooms], params[:Bathrooms])
    end
    
    def show()
        @property = Property.find(params[:id])
        landlord = @property.landlord
        @average_score = landlord.reviews.average(:score).round(1)
    end


    def new
        @property = Property.new
    end
    
    def create
        @property = Property.new(property_params)
        if @property.save
        redirect_to @property
        else
        render 'new'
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

end
