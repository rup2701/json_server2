class EventAttendeesController < ApplicationController
  respond_to :json
  
  before_filter :find_event, :find_user
  
  def index
    puts @event.id
    puts @user.id
    
    @events = EventAttendee.all
    respond_with(@events)
  end
  
  def destroy
    @eventattendees = EventAttendee.find_by_sql("select * from event_attendees where user_id='#{params[:user_id]}' and event_id='#{params[:event_id]}'") 
    if @eventattendees.first.destroy!
      respond_with(@eventattendees.first)
    end
  end
  
  def create
    @eventattendee = @event.event_attendees.build(user_id: 1)
    if @eventattendee.save
      respond_with(@eventattendee)
    end
  end
  
  private
    def find_event
      @event = Event.find(params[:event_id])
    end
    
    def find_user
      @user = User.find(params[:user_id])
    end
   
   def to_json
     
   end
end
