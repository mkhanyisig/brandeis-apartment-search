Team 4 - Brandeis Apartment Search
COSI 166b - Capstone For Software Engineering
Professor Salas
December 4th, 2022
Final Report

What the purpose of the product is, what kind of user would want it. 

The purpose of this product is to create a platform to centralize information about apartments/houses for Brandeis students. Any one who lives off campus has probably experienced using multiple different websites and facebook groups,  which present a lot of issues with unresponsive brokers and postings not being clear on the requirements for housing. A horrible time finding housing is so common for people new to the area or anyone looking to make a switch. This pain point and need for a viable solution is especially evident now that it’s even harder for Junior/Seniors to get housing due to the increasing number of students on campus and the limited housing. This coupled with new graduate students who also try to search for housing options near the campus area, a unified platform that caters to such student needs is a problem that can be solved with a good technology solution. We want to get rid of the stress students experience trying to find housing and try to minimize it by creating a central platform for locating for all their housing needs.

Summarize the functionality, but don’t write a detailed page by page user guide. 

Through the Brandeis Apartment Search platform, landlord users can post a property to the website and students can add a review to the property so people have a sense of what living at the property is like and view other student’s  review comments plus overall score of tenant experience. Through the platform, students can browse housing option listings, and if a student likes the property then they can add it to their wishlist. Adding a housing option to the wishlist triggers an email sent to the landlord indicating interest in the property, which opens the door for a conversation about more detail and a potentially scheduled tour.

Our Schema  

Landlord: id, email
Property: id, landlord_id, address, rent
Student: id, email
Wishlist: student_id, property_id, is_interested
User: is_student, landlord_id(nullable), student_id(nullable)
Review: landlord_id, student_id, text

Technologies Used (Tech Stack)

We used Figma to prototype our web page User Interfaces. Our project was developed using the Ruby on Rails framework which emphasizes a Model View Controller (MVC) design pattern and we followed a Test Driven Development approach as well. Our project consisted of multiple Ruby gem files imported to support different functionality needed. Our user page Views were written in vanilla HTML and CSS embedded ruby (erb) files, and Bootstrap provided efficient styling options. Our version control and collaboration platform of choice was GitHub as our team consisted of multiple collaborating student contributors. Our Github project branch was linked to the Heroku service to deploy our project code. For team collaboration outside of class meetings

Implementation detail and challenges

We built an interface for users to filter properties based on fields such as rent, washroom numbers etc. This is done by using queries.  We could also send email notifications to landlords and students once the student adds a certain property on the wishlist.This is implemented by using the built-in mail function. Also, the student can see the properties that he put into wishlist from our website, and the landlord can see the student who is interested in his property. This is implemented by the many to many table wishlist.  We would like to introduce map and search features in the near future, but they are both not main features and depend on our time availability.

Development, deployment, testing and scaling methodologies and results.

First and foremost, we created four lists in Trello which includes Backlog, Work In Progress, Complete and Abandon so that every team member was clear about the overall development process, in other words, the features under development. After agreeing on the development plan, each team member was assigned with specific features. During the implementation process, the developer would create a new branch for that specific feature. We applied TDD (Test-driven development) to some features to ensure the basic and core functions work exactly as expected. After finishing coding and passing both manual tests and automatic tests (model tests, controller tests), the developer would merge the curdev branch to the current branch and solve all the conflicts to make sure it would not cause problems with others’ new updates in curdev. Finally, the developer would merge the current branch into curdev and push it to github so that all team members can retrieve his updates. In addition, continuous integration and deployment were implemented. Everytime we merged curdev to main branch, all tests would automatically be run and if all tests passed, it would be pushed to Heroku as well. The application can be scaled either horizontally by adding more servers or vertically by using beefer servers. Since the application is aimed at apartment search for Brandeis students, we assume the scale won’t get too large. And everything is held on Heroku now including the database. 

Application Architecture
*image of architecture diagram link: https://docs.google.com/document/d/1yB4uRmflaGeEVtXM03kt3Vfbp39OUepJd3cXzTdBZmk/edit?usp=sharing*

Names and emails of the team members
John Lervandal, JohnLervandal@brandeis.edu
Yunbin Tu, yunbintu@brandeis.edu 
Jiafan He, jiafanh2@brandeis.edu 
Mkhanyisi Gamedze, mggamedze@brandeis.edu 

Team Project Reflections
From the ideation to implementation phase of our project, collaboration and brainstorming were a team effort throughout ensuring integration of our ideas. Using Trello made breaking down tasks easier for the whole team to follow progress on what each of us worked on. Github collaboration through feature branches and pull requests followed some of the expected standard practices within software development. We were able to complete most of our planned features to get a working site. 
