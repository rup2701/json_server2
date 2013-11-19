class UsersController < ApplicationController
  respond_to :html, :json
  
  # index
  def index
    @users = User.all
    respond_with(@users)
  end

  def show
    @user = User.find(params[:id]) 
  end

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

  # permit the bulk assignment of these params.
  def user_params
    params.require(:user_params).permit(:email, :first_name, :last_name, :password)
  end
end
