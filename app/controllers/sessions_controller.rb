class SessionsController < ApplicationController
  
  respond_to :json, :html
  # force_ssl
  
  def new
  end

  def create        
    logger.debug "Session hash: #{params[:session]}"
     
     
    if (params[:facebook_auth_token])
      # set authentication type to 'facebook'      
      provider = :facebook

      # fetch the fb graph using the fb auth_token.
      @graph = Koala::Facebook::API.new(params[:facebook_auth_token])

      # fetch current user's fb profile.
      profile = @graph.get_object("me")
      
      # extract the user id to check if the user already has an account.
      id = profile[:id]
    elsif (params[:session][:email])
      # set authentication type to 'email/password'.
      provider = :email
      
      # extract user email from params to check if the user already has an account.
      id = params[:session][:email]
    end


    # If a user has logged in using an RV account, and then completes the FB login flow, perform
    # the following needs to be merged:
    #    1. The account created by the app.
    #    2. Information from Facebook identifying the person's facebook account.
    if (session[:user_id] || signed_in?)
      if (session[:auth_provider] == :email)
        # Associate the Facebook account with the already logged-in account
        User.find(session[:user_id]).add_facebook_provider_and_id(provider, id)
        
        render json:  {status: "Facebook account info merged into your account."}
      elsif (session[:auth_provider] == :facebook)
        # TODO: Adding RV login info to a Facebook Login created account
        # User.find(session[:user_id]).add_email_provider(provider, params[:session][:email], params[:session][:password])
        
      end
    else
      # sign in or do user sign up.
      if (provider == :facebook)
        logger.debug "Sign in using facebook ..."
        auth = Authentication.find_or_create_facebook_profile(profile)
        logger.debug auth
        
        user = User.find(auth.user_id)
        session[:user_id] = user.id
        session[:auth_provider] = provider
        render  json: { uid: auth.user_id, first_name: user.first_name, last_name: user.last_name}
      else
        # auth = Authentication.find_or_create_email_profile(params)
        logger.debug "Authenticating user using email and password."
        user = User.authenticate(params[:session][:email],
                             params[:session][:password])
                             
        if user.nil?
          # authentication failed
          logger.debug "Authentication failed for #{params[:session][:email]}"
          render json: { error: "User authentication failed." }
        else
          logger.debug "Successfully authenticated user with id: #{params[:session][:email]}"
          # session[:user_id] = user.id
          session[:auth_provider] = provider
          sign_in user
          
          logger.debug "User details: #{user.inspect}"
          render  json: { uid: user.id, first_name: user.first_name, last_name: user.last_name }
          
        end
      end

      # return the new or signed in user
      # respond_with(auth.user)
    end
  end

  # def destroy
    # session[:user_id] = nil
    # render :json => "You've logged out."
  # end


  def destroy
    session[:user_id] = nil
    sign_out
    logger.debug "Successfully logged out ..."
    # redirect_to root_path
    render :json => "You've logged out."
    1
  end
  
  def failure
    render :json => "Sorry, but you didn't allow access to our app."
  end
  
  
end