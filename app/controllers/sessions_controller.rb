class SessionsController < ApplicationController
  respond_to :json, :html
  
  def new
  end

  def create
    puts "Facebook auth token passed in: #{params[:facebook_auth_token]}"
    puts "Email/password passed in:  " if (params[:email])

    if (params[:facebook_auth_token])
      provider = "facebook"

      # if facebook auth token is present then fetch the fb graph
      @graph = Koala::Facebook::API.new(params[:facebook_auth_token])

      # fetch profile for the current user
      profile = @graph.get_object("me")
      logger.debug profile['id']
      id = profile['id']
    elsif (params[:email])
      provider = "email"
      id = params[:email]
    end

    if (session[:user_id])
      logger.debug "User is signed in"
      # Means our user is signed in. Add the authentication to the user.
      if (provider == "facebook")
        User.find(session[:user_id]).add_facebook_provider_and_id(provider, id)
        render :json => "User signed in using facebook."
      elsif (provider == "email")
        User.find(session[:user_id]).add_email_provider(provider, params[:email], params[:password])
         render :json => "User signed in using email/password."
      end
    else
      # Log him in or sign him up.
      if (provider == "facebook")
        logger.debug "Get FB authentication"
        auth = Authentication.find_or_create(provider, profile)
        logger.debug auth
      else
        auth = Authentication.find_or_create(provider, params)
      end

      # Create the session
      session[:user_id] = auth.user.id
      logger.debug "New session created for user with ID:  #{session[:user_id]}"

      # return the new or signed in user
      respond_with(auth.user)
    end
  end

  def destroy
    session[:user_id] = nil
    render :json => "You've logged out."
  end

  def failure
    render :json => "Sorry, but you didn't allow access to our app."
  end
  
  
end