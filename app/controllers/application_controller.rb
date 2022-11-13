class ApplicationController < ActionController::Base
    def hello
        render html: "Brandeis Apartment Search"
    end 
end
