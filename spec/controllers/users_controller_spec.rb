require 'spec_helper'

describe UsersController do
  
  describe "User should be signed up" do
    before do
      @user = FactoryGirl.create(:user)
      @attr = { email: @user.email, password: @user.password , last_name: @user.last_name, first_name: @user.first_name}
    end
    
    it "should create a new user" do
      post :create, user_params: @attr
     
      @new_user = User.find_by(email: @user.email) 
      @new_user.should eq @user
    end
  end

end