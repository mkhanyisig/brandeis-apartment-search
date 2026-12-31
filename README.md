### Brandeis Apartment Search

> **Hosted demo (`demo` branch).** A working snapshot of the 2022 class project, kept as close to the original as practical. `main` is the untouched class submission.
>
> - **Demo logins** (fictional accounts):
>   - student: `demo_student` / `brandeis-demo`
>   - landlord: `demo_landlord` / `brandeis-demo`
> - **Data:** all landlords, students, properties and reviews are fictional seed data (`db/seeds.rb`).
> - **Read-only:** sign-up, posting, editing, reviews, wishlist changes and uploads are refused, and the app shows a message instead (`lib/read_only_demo.rb`). Email is turned off.
> - **Changes from `main`:**
>   - Ruby 3.4 / Rails 8.1;
>   - offline seeds;
>   - no network geocoding, using stored coordinates;
>   - dead image links pointed at the team's copies in `app/assets/images`.

Summary: Brandeis Apartment Search is a two-sided platform where both landlords can post their listing to specifcally Brandeis students and Brandeis students can find housing near campus. For many students finding off campus housing can be very diffcult with mutliple different websites and facebook groups as well as potentially scammers and lack of information on landlords. We want to create a centralized platform safe for Brandeis students with verfied housing as well as landlord reviews so people can see what they're getting into.

Features: Postings Properties, Filtering(Price, Bedrooms, Bathrooms, In-Laundry Unit, Distance to Campus, etc), Log-In/Sign-Up, WishList, (CRM) - Tenant & Landlord Dashboard. Landlord Reviews (Rate My Professor for landlords), Mailing feature on sign-up and 

Trello Link: https://trello.com/b/9N1LRoab/brandeis-apartment-search

Heroku Link: https://blooming-waters-59803.herokuapp.com/

Final report: https://docs.google.com/document/d/1yB4uRmflaGeEVtXM03kt3Vfbp39OUepJd3cXzTdBZmk/edit

logo: https://github.com/JohnLervandal/brandeis_apartment_search/blob/main/app/assets/images/brandeis-apartment-logo.png

URLS/Routes: 
/properties
/properties/list
/landlords/inquiries
/student/inquiries
/signup
/login
/static_pages/about
/reviews
/reviews/new
/properties/#/edit
/properties/new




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

**Wishlist Table**
student_id; reference 
property_id; reference

**User Table**
username
email
password_digest


**Gems**
gem "will_paginate",           "3.3.1"
will_paginate provides a simple API for performing paginated queries with Active Record, DataMapper and Sequel, and includes helpers for rendering pagination links in Rails, Sinatra and Merb web apps.

gem "bootstrap-will_paginate", "1.0.0"
Hooks into will_paginate to format the html to match Twitter Bootstrap styling.

gem 'kaminari'
Kaminari is a Scope & Engine based, clean, powerful, agnostic, customizable and sophisticated paginator for Rails 4+

gem 'devise'
Flexible authentication solution for Rails with Warden

gem "minitest",                 "5.15.0"
minitest provides a complete suite of testing facilities supporting TDD, BDD, mocking, and benchmarking.

gem "minitest-reporters",       "1.5.0"
Death to haphazard monkey-patching! Extend Minitest through simple hooks.

gem "figaro"
Used to hide senstive information like usernames and passwords and automatically uses a .gitignore so it doesn't appear anywhere online.

gem "geocode"
Used to find latitude and longitude deatails from property address added to the tables as well, to display accurately on map

**How To Run Test**
```
rail test
rails test system
```
