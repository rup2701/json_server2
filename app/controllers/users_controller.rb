class UsersController < ApplicationController
  respond_to :html, :json
  
  # index
  def index
    # @user = User.find(params[:id])
    @users = User.find_by_sql("select * from users where id != '1'")

    @all_the_events = Array.new

    @users.each do |user|
      @events = user.events
      @all_the_events.concat(@events)
    end
    
    respond_with(@all_the_events)
  end

  def show
    @user = User.find(params[:id])

    @events = @user.all_events
  
    respond_with(@events)
 
  end

  def create
    @user = User.find_or_create_by(user_params)
    logger.debug "#{user_params.inspect}"
    logger.debug "New user: #{@user.attributes.inspect}"

    logger.debug "New user: #{@user.attributes.inspect}"
    respond_with(@user)
  end

  def new
    @user = User.new
  end

  private

  def user_params
    params.require(:user).permit(:email, :first_name, :last_name, :password, :password_confirmation)
  end
end
