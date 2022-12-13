class UserMailer < ApplicationMailer
    default from: 'brandeisapartmentsearch@gmail.com'
  
    def welcome_email(user)
      @user = user
      mail(to: @user.email, subject: 'Welcome to My Brandeis Apartment Search!')
    end

    def inquiry_email(user, wishlist)
      @user = user
      @wishlist = wishlist
      mail(to: @wishlist.property.landlord.email, cc: @user.email, subject: 'You have a new inquiry!')
    end

  
  end