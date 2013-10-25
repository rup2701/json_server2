class EventAttendeesController < ApplicationController
  respond_to :json
  
  before_filter :find_event, :find_user
  
  def index
    @users = []
    @eventattendees = @event.event_attendees
    @eventattendees.each do |eventattendee|
      @users << eventattendee.user
    end
    
    respond_with(@users)
  end
  
  def destroy
    @eventattendees = EventAttendee.find_by_sql("select * from event_attendees where user_id='#{params[:user_id]}' and event_id='#{params[:event_id]}'") 
    if @eventattendees.first.destroy!
      respond_with(@eventattendees.first)
    end
  end
  
  def create
    @eventattendee = @event.event_attendees.create(user_id: @user.id)
    if @eventattendee.save
      respond_with(@eventattendee)
    end
  end
  
  private
    def find_event
      @event = Event.find(params[:event_id])
    end
    
    def find_user
      @user = User.find(session[:user_id])
      logger.debug "<Event_Attendees> User found: #{@user.inspect}"
    end
   
   
end
