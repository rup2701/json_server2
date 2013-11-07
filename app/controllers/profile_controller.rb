class ProfileController < ApplicationController
  respond_to :json, :html
  
  def index
    logger.debug "In ProfileController#index"
    if signed_in?
      # if signed using email/password
      respond_with(User.find(current_user.id)) 
    elsif
      # if signed using facebook
      respond_with(User.find(session[:user_id]))
    end
    
  end
  
  def new
  end

  def show
    logger.debug "In ProfileController#show"
    respond_with(Profile.find(params[:id]))
    
  end
  
  def create
    # User.find(session[:user_id])
  end
  
end
