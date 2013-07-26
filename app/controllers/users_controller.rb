class UsersController < ApplicationController
   respond_to :html, :json
  
  def index
    @user = User.find_by_email("rupesh2701@yahoo.com")
    @events = @user.events
    respond_with(@events)
  end
  
  def show
    @user = User.find(params[:id])
    
    @events = @user.events
    respond_with(@events)
  end

 def create
    @user = User.new(params[:user])
    if @user.save
      respond_with(@user)
    end
  end
  
  def new
    @user = User.new
  end
end
