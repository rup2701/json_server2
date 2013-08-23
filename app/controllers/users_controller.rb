class UsersController < ApplicationController
   respond_to :html, :json
  
  def index
    # @user = User.find_by_email("rupesh2701@yahoo.com")
    # @user = User.find(params[:id])
    @users = User.find_by_sql("select * from users where id != '1'")

    @all_the_events = Array.new
    
       
    @users.each do |user|
      puts user.id
 
      @events = user.events
      @all_the_events.concat(@events)
      # @returnedevents + @events
      # @events.each do |event|
        # @all_events += event
      # end
    end 
    # @events = @user.events
    # @events = @user.participations
    respond_with(@all_the_events)
  end
  
  def show
    @user = User.find(params[:id])
    
    @events = @user.all_events
    # @participations = @user.participations
    # if @participations.empty? == false 
      # @events << @participations
    # end
#     
    # # @events = @user.all_events
    respond_with(@events)
    # respond_with(@participations)
  end

 
 def create
    # @user = User.new(user_params)
    @user = User.find_or_create_by(user_params)
    logger.debug "#{user_params.inspect}"
    # logger.debug "New user: #{@user.attributes.inspect}"
    
    # if @user.save
      logger.debug "New user: #{@user.attributes.inspect}"
      respond_with(@user)
    # end  
  end
  
  
  def new
    @user = User.new
  end
  
  private
    def user_params
      params.require(:user).permit(:email, :first_name, :last_name)
      # params.permit(user: [ :email, :first_name, :last_name ])
    end
    
end
