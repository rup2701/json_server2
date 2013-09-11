class ProfileController < ApplicationController
  respond_to :json
  
  def index
    logger.debug  "Remember token: #{session[:user_id]}"
    respond_with(User.find(session[:user_id]))
  end
  
  def new
  end

  def create
    User.find(sessions[:user_id])
  end
  
  def show
  end
end
