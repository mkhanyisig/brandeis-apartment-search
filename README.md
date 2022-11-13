### Brandeis Apartment Search

Summary: Brandeis Apartment Search is a two-sided platform where both landlords can post their listing to specifcally Brandeis students and Brandeis students can find housing near campus. For many students finding off campus housing can be very diffcult with mutliple different websites and facebook groups as well as potentially scammers and lack of information on landlords. We want to create a centralized platform safe for Brandeis students with verfied housing as well as landlord reviews so people can see what they're getting into.

Features: Postings Properties, Filtering(Price, Bedrooms, Bathrooms, In-Laundry Unit, Distance to Campus, etc), Log-In/Sign-Up, WishList, (CRM) - Tenant & Landlord Dashboard. Landlord Reviews (Rate My Professor for landlords).

Trello Link: https://trello.com/b/9N1LRoab/brandeis-apartment-search

Heroku Link: https://blooming-waters-59803.herokuapp.com/

URLS/Routes: get "signup", to: "users#new" get "login", to: "sessions#new" post "login", to: "sessions#create" delete "logout", to: "sessions#destroy" resources :users, except: [:new] resources :lease_relationships resources :reviews resources :properties do collection do get "search" get "filter" get "results" post "results" end member do get "details" end end resources :properties resources :landlords resources :students resource: wishlist get "/landlord/reviews", to: "landlords#review" get "/inquiries", to: "landlords#inquiries" post "/delete_inquiry", to: "landlords#delete_inquiry", as: "delete_inquiry"

**Database Schema**

**Landlord Table**
Name Email Review_Overall

**Property Table** 
is_graduate_allowed address is_undergrad_allowed landlord_id; reference rent_per_month time_from_campus_walking time_from_campus_driving has_onstreet_parking has_garage_parking number_of_rooms number_of_bathrooms in_unit_laundry is_utilities_included is_furnished additional_info

**Review Table**
landlord_id; reference student_id; reference score review

**Students Table** 
name 
email 
class_standing

**Lease_Relationship** Table student_id; reference property_id; reference landlord_id; reference lease_start_date lease_end_date paid_security_deposit paid_last_month_deposit

**Planned Views**

Property Listing Property Page Property Tracker(Not Implemented) View Inquiries (Landlord) Landlord (Add/Remove Property) Sign Up/Login Page HomePage About Page

**Gems**
Pagination

**How To Run Test**
```
rail test
rails test system
```