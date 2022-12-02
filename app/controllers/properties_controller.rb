class PropertiesController < ApplicationController
    include ApplicationHelper
    #before_action :set_property, only: %i[:show, :destroy]
    before_action :check_accessibility_landlord, only: [:create]
    before_action :check_accessibility_student, only: [:add_to_wishlist]
    def index
        cur_user
        @properties = Property.paginate(:page => params[:page], :per_page => 10)
    end

    def cur_user 
        @user = User.find_by(id: session[:user_id])
    end

    def results
        cur_user
        @properties = Property.where("rent_per_month <= ?", "#{params[:rent_per_month]}")
        @properties = @properties.where("number_of_rooms <= ?", "#{params[:number_of_rooms]}")
        @properties = @properties.where("number_of_bathrooms <= ?", "#{params[:number_of_bathrooms]}")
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
        cur_user
        @property = Property.find(params[:id])
        landlord = @property.landlord
        @average_score = landlord.reviews.average(:score).round(1)
    end

    def list
        cur_user
        if !@user.is_student
            @landlord = Landlord.find_by(id: @user.landlord_id)
            @properties = Property.where("landlord_id = ?", "#{@landlord.id}")
            puts(Landlord.all)
        end 
        
    end 

    def new
        cur_user
        @property = Property.new
    end
    
    def create
        cur_user
        if !@user.is_student
            @landlord = Landlord.find_by(id: @user.landlord_id)
        end 
        @property = Property.new(property_params)
        @property.landlord_id = @landlord.id
        respond_to do |format|
            if @property.save
                format.html { redirect_to "/properties/list", notice: 'Property was successfully created.' }
                format.json { render :list, status: :created, location: @property }
            else
                format.html { render :create }
                format.json { render json: @property.errors, status: :unprocessable_entity }
            end
        end
    end 
    
    def edit
        cur_user
        @property = Property.find(params[:id])
    end
    
    def update
        cur_user
        @property = Property.find(params[:id])
        respond_to do |format|
        if @property.update(property_params_update)
            format.html { redirect_to "/properties/list", notice: 'Property was successfully updated.' }
            format.json { render :edit, status: :ok, location: @property }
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
            puts("Property already added to wishlist")
        end
    end

    def destroy
        @property = Property.find(params[:id])
        @property.destroy
        flash[:success] = "Property deleted"
        redirect_to "/properties/list"
    end

    def filter
        cur_user
    end 

    private 

    def property_params
        params.permit(:address, :image, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :distance_from_campus_walking, :distance_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :is_utilities_included, :is_furnished, :additional_info)
    end

    def property_params_update
        params.require(:property).permit(:address, :image, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :distance_from_campus_walking, :distance_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :is_utilities_included, :is_furnished, :additional_info)
    end



end
