class EventsController < ApplicationController
  respond_to :json

  before_filter :find_user
  
  def index
    if (params[:search].eql? "all")
      @events = Event.public_events(session[:user_id])
      logger.debug "Fetching all public events"
    else
      @events =  @user.events +  @user.participations
      logger.debug "Fetching all the events and participations for user with id: #{@user.id} #{@events}."
    end
    respond_with(@events)
  end

  def create
    @event = @user.events.create(new_event_params)
    if @event.save
      logger.debug "New event created: #{@event.inspect}"
      
      # get the email list for attendees for this event.
      attendees = params[:attendees_email_list]
      if attendees.nil? == false
        attendees.each do |email|
          @attendee_to_add = User.find_by(email: email)
          if @attendee_to_add.nil? == false
            attendee = @event.event_attendees.create(user_id: @attendee_to_add.id)
            logger.debug "Added attendee with #{email} to the event."
          else
            logger.debug "Attendee with email: #{email} not found."
          end
        end
      end
      
      render json: {success: 1, event: @event}
    else
      logger.warn "Failed to create a new event."
      render json: {success: 0, error: "Could not create a new event. "}
    end

  end

  def show
    puts 'in show'
    @event = @user.events.find(params[:id])
    respond_with(@event)
  end

  def destroy
    @event = @user.events.find(session[:user_id])
    @event.destroy
    render json: { success: "Event with #{params[:id]} deleted"}
  end

  private

  def find_user
    # logger.debug "Remember token: #{cookies[:remember_token]}"
    @user = User.find(session[:user_id])
    # @user = User.find(current_user.id) // TODO: Working code. Returns a user when using a permanent cookie 
    logger.debug "EventsController#find_user: Found user: #{@user.inspect}"
  end

  def new_event_params
    params.require(:new_event_params).permit(:user_id, :event_title, :date, :organizer, :category, :address, :city, :state, :zip, :event_type, :distance)
  end
end
