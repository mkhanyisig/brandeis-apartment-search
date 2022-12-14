class PropertiesController < ApplicationController
    include ApplicationHelper
    #before_action :set_property, only: %i[:show, :destroy]
    before_action :check_accessibility_landlord, only: [:create]
    before_action :check_accessibility_student, only: [:add_to_wishlist]
    def index
        cur_user
        @properties = Property.paginate(:page => params[:page], :per_page => 10)
    end
    
    def delete_file
        file = ActiveStorage::Attachment.find(params[:id])
        file.purge
        redirect_back(fallback_location: properties_path)
      end

    def cur_user
        @user = User.find_by(id: session[:user_id])
    end

    def human_boolean(boolean)
        boolean ? 'Yes' : 'No'
    end

    def results
        @properties = Property.all
        cur_user
        @properties = Property.all
        if params[:rent_per_month].present?
            @properties = @properties.where("rent_per_month <= ?", params[:rent_per_month])
        end

        if params[:max_occupancy].present?
            @properties = @properties.where("max_occupancy <= ?", params[:max_occupancy])

        end
        if params[:number_of_rooms].present?
            @properties = @properties.where("number_of_rooms <= ?", params[:number_of_rooms])

        end
        if params[:number_of_bathrooms].present?
            @properties = @properties.where("number_of_bathrooms <= ?", params[:number_of_bathrooms])

        end
        if params[:distance_from_campus_walking].present?
            @properties = @properties.where("time_from_campus_walking <= ?", params[:time_from_campus_walking])

        end
        if params[:distance_from_campus_driving].present?
            @properties = @properties.where("time_from_campus_driving <= ?", params[:time_from_campus_driving])
        end

        if params[:has_garage_parking].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("has_garage_parking = ?", params[:has_garage_parking])
            end
        end
        if params[:has_onstreet_parking].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("has_onstreet_parking = ?", params[:has_onstreet_parking])
            end
        end
        if params[:in_unit_laundry].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("in_unit_laundry = ?", params[:in_unit_laundry])
            end
        end

        if params[:is_pet_allowed].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("is_pet_allowed = ?", params[:is_pet_allowed])
            end
        end

        if params[:is_utilities_included].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("is_utilities_included = ?", params[:is_utilities_included])
            end
        end

        if params[:is_furnished].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("is_furnished = ?", params[:is_furnished])
            end
        end

        if params[:is_undergrad_allowed].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("is_undergrad_allowed = ?", params[:is_undergrad_allowed])
            end
        end

        if params[:is_graduate_allowed].present?
            if params[:has_garage_parking] != "Not Specified"
                @properties = @properties.where("is_graduate_allowed = ?", params[:is_graduate_allowed])
            end
        end

        if params[:address].present?
            @properties = @properties.where("address ILIKE ?", "%#{params[:address]}%")
        end
        flash[:success] = "Filter applied"

    end

    def show
        cur_user
        @property = Property.find(params[:id])
        landlord = @property.landlord
        if landlord.reviews.count > 0
            @average_score = landlord.reviews.average(:score).round(1)
        end
    end

    def list
        cur_user
        @landlord = Landlord.find_by(id: @user.landlord_id)
        @properties = Property.where("landlord_id = ?", "#{@landlord.id}")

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
                format.html { redirect_to "/properties/list" }
                flash[:success] = "Property created"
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
            format.html { redirect_to "/properties/list" }
            flash[:success] = "Property updated"
            format.json { render :edit, status: :ok, location: @property }
        else
            format.html { render :edit }
            format.json { render json: @property.errors, status: :unprocessable_entity }
        end
    end
    end

    def add_to_wishlist
        cur_user
        wishlist= Wishlist.where("property_id = ? AND student_id = ? AND is_interested = FALSE", params[:property_id], @user.student_id)
        wishlist.destroy_all
        @wishlist = Wishlist.new(property_id: params[:property_id])
        @wishlist.student_id = @user.student_id
        @wishlist.is_interested = true
        UserMailer.inquiry_email(@user, @wishlist).deliver_now
        if @wishlist.save
            flash[:success] = "Property added to wishlist"
            redirect_to '/students/inquiries'
        else
            flash[:danger] = "Property already added to wishlist"
            redirect_to '/students/inquiries'
        end
    end

    def destroy
        @property = Property.find(params[:id])
        @property.destroy
        flash[:danger] = "Property deleted"
        redirect_to "/properties/list"
    end

    def filter
        cur_user
    end

    private

    def property_params
        params.permit(:address, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :time_from_campus_walking, :time_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :latitude, :longitude, :is_utilities_included, :is_furnished, :additional_info, image: [])
    end

    def property_params_update
        params.require(:property).permit(:address, :max_occupancy, :rent_per_month, :number_of_rooms, :number_of_bathrooms, :landlord_id, :is_undergrad_allowed, :is_graduate_allowed, :time_from_campus_walking, :time_from_campus_driving, :has_garage_parking, :has_onstreet_parking, :in_unit_laundry, :is_pet_allowed, :latitude, :longitude, :is_utilities_included, :is_furnished, :additional_info,  image: [])
    end



end
