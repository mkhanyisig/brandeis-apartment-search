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
    end
    
    # Path: brandeis_apartment_search\app\models\landlord.rb
    class Landlord < ActiveRecord::Base
    has_many :apartments
    has_many :reviews, :through => :apartments
end
