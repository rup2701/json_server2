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

user = User.find(1)
user.events.build(event_title:'Levi\'s Gran Fondo',
                 organizer: 'Levi Leipheimer',
                 address: 'Santa Rosa City Hall',
                 city: 'Santa Rosa',
                 state: 'CA',
                 zip: '95030',
                 event_type: 'Cycling',
                 distance: '105 mi'
                 )
                 
user.events.build(event_title:'Marina run',
                 organizer: 'Rupesh Pandey',
                 address: 'Marina Blvd',
                 city: 'San Francisco',
                 state: 'CA',
                 zip: '94123',
                 event_type: 'Run',
                 distance: '5 mi'
                 )
                 
user.events.build(event_title:'Pt. Reyes',
                 organizer: 'Andrew Philips',
                 address: 'Sports Basement',
                 city: 'San Francisco',
                 state: 'CA',
                 zip: '94123',
                 event_type: 'Cycling',
                 distance: '75 mi'
                 )