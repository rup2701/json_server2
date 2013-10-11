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
    logger.debug "Array of events: #{@all_the_events.inspect}"
    respond_with(@all_the_events)
  end

  def show
    @user = User.find(params[:id])
    @events = @user.all_events  
    respond_with(@events) 
  end

  # def create
    # @user = User.find_or_create_by(user_params)
    # logger.debug "#{user_params.inspect}"
    # logger.debug "New user: #{@user.attributes.inspect}"
# 
    # respond_with(@user)
  # end

  def create
    @user = User.new(user_params)
    if @user.save
      sign_in @user
      render json: { uid: @user.id, first_name: @user.first_name, last_name: @user.last_name}
      # flash[:success] = "Welcome to the SampleZ App!"      
      # redirect_to @user
    else
      # @title = "Sign up"
      # render 'new'
      render json: {error: "User signup failed "}
    end
  end
  
  def new
    @user = User.new
  end

  private

  def user_params
    params.require(:user_params).permit(:email, :first_name, :last_name, :password)
  end
end
