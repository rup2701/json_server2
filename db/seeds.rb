# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).
#
# Examples:
#
#   cities = City.create([{ name: 'Chicago' }, { name: 'Copenhagen' }])
#   Mayor.create(name: 'Emanuel', city: cities.first)

# puts 'CREATING ROLES'
# Role.create([
  # { :name => 'admin' }, 
  # { :name => 'user' }, 
  # { :name => 'VIP' }
# ], :without_protection => true)
# puts 'SETTING UP DEFAULT USER LOGIN'

rupesh = User.new(first_name: "Rupesh", 
           last_name: "Pandey",
           email: "rupesh2701@yahoo.com",
           password: "jaguar27")
rupesh.save
           
andy = User.new(first_name: "Andy", 
           last_name: "Philips",
           email: "aphilips@yahoo.com",
           password: "password")
andy.save

fabian = User.new(first_name: "Fabian", 
           last_name: "Cancellara",
           email: "fabian@yahoo.com",
           password: "fabian")
fabian.save

rupesh.events.destroy_all
andy.events.destroy_all
           
rupesh = User.find(1)
rupesh.events.build(event_title:'Mt. Tam - Alpine Dam',
                 organizer: 'Rupesh Pandey',
                 date: DateTime.parse('15th Aug 2013 09:00:00 AM'),
                 address: 'Santa Rosa City Hall',
                 city: 'Santa Rosa',
                 state: 'CA',
                 zip: '95030',
                 event_type: 'Cycling',
                 distance: '105 mi'
                 )
                 
rupesh.events.build(event_title:'Marina run',
                 organizer: 'Rupesh Pandey',
                 date: DateTime.parse('25th Aug 2013 09:00:00 AM'),
                 address: 'Marina Blvd',
                 city: 'San Francisco',
                 state: 'CA',
                 zip: '94123',
                 event_type: 'Run',
                 distance: '5 mi'
                 )
rupesh.save    
        
rupesh_event = rupesh.events.second
rupesh_event.event_attendees.build(user_id: 2)
rupesh_event.save
         
        
#
# Andy
#
         
andy = User.find(2)        
andy.events.build(event_title:'Pt. Reyes',
                 organizer: 'Andrew Philips',
                 date: DateTime.parse('15th Aug 2013 09:00:00 AM'),
                 address: 'Sports Basement',
                 city: 'San Francisco',
                 state: 'CA',
                 zip: '94123',
                 event_type: 'Cycling',
                 distance: '75 mi'
                 )
 andy.save                
 
 andys_event = andy.events.first
 andys_event.event_attendees.build(user_id: 1)
 andys_event.save
 
 #
 # Fabian
 # 
fabian = User.find(3)        
fabian.events.build(event_title:'V12 Gran Fondo',
                 organizer: 'Fabian Cancellara',
                 date: DateTime.parse('15th Aug 2013 09:00:00 AM'),
                 address: 'Marin',
                 city: 'Mill Valley',
                 state: 'CA',
                 zip: '94123',
                 event_type: 'Cycling',
                 distance: '135 mi'
                 )
 fabian.save   
 
 
 
