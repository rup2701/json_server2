# == Schema Information
#
# Table name: users
#
#  id                   :integer          not null, primary key
#  first_name           :string(255)
#  last_name            :string(255)
#  email                :string(255)
#  created_at           :datetime
#  updated_at           :datetime
#  salt                 :string(255)
#  encrypted_password   :string(255)
#  used_email_addresses :string(255)
#

require 'spec_helper'

describe User do 
  before do
     @user = User.new(first_name: "Example", 
                      last_name: "User",
                      email: "user@example.com",
                      password: "foobar")
  end
  
  subject { @user }
  
  it { should respond_to(:first_name) }
  it { should respond_to(:last_name) }
  it { should respond_to(:email) }
  it { should respond_to(:password) } 
  it { should_not respond_to(:used_email_addresses) }
  
  it { should respond_to(:events) }
    
  describe "should have an encrypted password attribute" do
    it { should respond_to(:encrypted_password) }
  end
  
  describe "should set the encrypted password" do
    it { expect(:encrypted_password).not_to be_blank }
  end
  
  describe "should have a salt attribute" do
    it { should respond_to(:salt) }
  end

  #verify the subject is valid
  it { should be_valid }
  
  describe "when first name is not present" do
    before { @user.first_name = " " }
    it { should_not be_valid }
  end

  describe "when last name is not present" do
    before { @user.last_name = " " }
    it { should_not be_valid }
  end

  describe "when email is not present" do
    before { @user.email = " " }
    it { should_not be_valid }
  end

  describe "when password is not present" do
    before { @user.password = " " }
    it { should_not be_valid }
  end


  describe "with a password that's too short" do
    before { @user.password =  "a" * 5 }
    it { should_not be_valid }
  end
    
  describe "when email format is invalid" do
    it "should be invalid" do
      addresses = %w[user@foo,com user_at_foo.org example.user@foo.
                     foo@bar_baz.com foo@bar+baz.com]
      addresses.each do |invalid_address|
        @user.email = invalid_address
        expect(@user).not_to be_valid
      end
    end
  end

  describe "when email format is valid" do
    it "should be valid" do
      addresses = %w[user@foo.COM A_US-ER@f.b.org frst.lst@foo.jp a+b@baz.cn]
      addresses.each do |valid_address|
        @user.email = valid_address
        expect(@user).to be_valid
      end
    end
  end
  
  describe "when email address is already taken" do
    before do
      user_with_same_email = @user.dup
      user_with_same_email.email = @user.email.upcase # test for case-insensitivity 
      user_with_same_email.save
    end
    it { should_not be_valid }
  end
   
   
  describe "return value of authenticate method" do
    before { @user.save }
    
    describe "with valid password" do
      it { should eq User.authenticate(@user.email, @user.password) }
    end
    
    describe "with invalid password" do
      it { should_not eq User.authenticate(@user.email, "invalid_password") }  
    end
    
    describe "with invalid email" do 
      it { should_not eq User.authenticate("invalid email", @user.password)  }
    end  
  end
  
end
