class EventsController < ApplicationController
  respond_to :json
  
  before_filter :find_user
  
  def index
    @events = @user.events
    respond_with(@events)
  end
  
  def create
    @event = @user.events.create(new_event_params)
    if @event.save
      logger.debug "New event created: #{@event.inspect}"
      respond_with(@event)
    else
      render json: {error: "Could not create a new event. "}
    end
  end
  
  def show
    puts 'in show'
    @event = @user.events.find(params[:id])
    respond_with(@event)
  end
  
  def destroy
    @event = @user.events.find(params[:id])
    @event.destroy
  end
  
  private
    def find_user
      # logger.debug "Remember token: #{cookies[:remember_token]}"
      @user = User.find(session[:user_id])
      logger.debug "Found user: #{@user.inspect}"
    end
    
    def new_event_params
      params.require(:new_event_params).permit(:user_id, :event_title, :date, :organizer, :address, :city, :state, :zip, :event_type, :distance)
    end
end
