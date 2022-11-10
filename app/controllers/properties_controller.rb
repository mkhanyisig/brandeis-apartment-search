class PropertiesController < ApplicationController
    def create: 
        @property = Property.new(params[:property])
        if @property.save
            redirect_to @property, :notice => "Successfully created property."
        else
            render :action => 'new'
        end
    end

    def index:
        @property = Property.all
    end 

end
