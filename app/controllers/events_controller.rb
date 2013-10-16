class EventsController < ApplicationController
  respond_to :json
  
  before_filter :find_user
  
  def index
    @events = @user.events
    respond_with(@events)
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
      logger.debug "Remeber token: #{cookies[:remember_token]}"
      @user = User.find(params[:user_id])
    end
end
