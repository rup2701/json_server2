class UserLocationsController < ApplicationController
  # so that respond_with knows which formats are
  # allowed in each of the individual actions
  respond_to  :json, :html
  
  def index
    # Issue #2 - github.
    # This group by query works against sqlite and mysql but does not work on postgresql. Fetches the most recent update for
    # upto 5 distinct uid's.
    # @userlocations = UserLocation.select("uid, lat, lng, max(created_at) date").group("uid").limit(5)

    # This is an attempt to hack the above query for postgresql. PG group-by impl requires that every non-aggregate column
    # selected (in select clause) should be listed in the group by clause. This ends up grouping on unique tuples<uid,lat,lng>
    # rather than uid
    # @userlocations = UserLocation.select("uid, lat, lng, max(created_at) date").group("uid").group("lat").group("lng").limit(5)

    # This group by works on both postgresql and sqlite. 12/24/12
    # SELECT "user_locations".* FROM "user_locations" WHERE (created_at IN (SELECT max(created_at) FROM "user_locations" GROUP BY uid))
    # For MVP or in production case - the performance of this query needs to be evaluated. Run "explain plan" to ascertain whether (i think
    # this is the case) full table scans are being done. Can this be improved using index or by other means.
    #
    # Also, this query does not work as expected when simultaneous updates("created_at") are performed by two different users. Under this
    # scenario two users will have at least one entry each in the database with a common created_at time. If for User A that was the last
    # update, and for User B an update was posted after the common created_at time - this query will return one tuple for User A, and two
    # tuples for User B since the query will match not only the latest update posted by user B but also the common created_at time returned
    # for user A.
    # We can consider two options to deal with this:
    # 1. For any User if more than one tuple is fetched the web/app server should return only one (the tuple with the latest time) to the
    #    client. (for the prototype)
    # 2. Modify the query to use a tuple <uid,created_at> in both the subquery and the where by clause of the main query. (for the MVP)
    #    For example something like this:
    #    select g.uuid, cat, g.lng, g.lat, g.note from rvtest g,
    #          (select UUID, max(created_at) as cat from rvtest group by UUID) k
    #          where k.uuid = g.uuid and k.cat = g.created_at;
    #    Effectively, the tuple becomes a Key against which the original table data is matched. Which means we MAY need to ensure that
    #    are Unique. How we implement Uniqueness is up in the air as each implementation has its pros and cons (database constraint,
    #    application logic, convention)

    subquery = UserLocation.select("max(created_at)").group("uid")
    @userlocations = UserLocation.select("uid, note, lat, lng, created_at, accuracy, speed, altitude, heading, num_updates, significant_update, battery_lvl, timestamp").where("created_at IN (#{subquery.to_sql}) and event_id = '#{params[:event_id]}'")

    # Requires further investigation. Distinct clause in my opinion should do the job but this does not work.
    # @userlocations = UserLocation.select("DISTINCT uid, lat, lng, created_at").order("uid").order("created_at desc")
    
    # respond with a dictionary of userlocation objects with key: userlocations
    # respond_with({userlocations: @userlocations}.as_json)
    
    # repond with an array of userlocations objects.
    respond_with(@userlocations)
  end

  def create
    @userlocation = UserLocation.new(user_location_param)
    logger.debug "Created location: #{@userlocation.inspect}"
    if @userlocation.save
      respond_with(@userlocation)
    end
  end

  def new
    @userlocation = UserLocation.new
  end

  def show
    @userlocation = UserLocation.find(params[:id])
  end

  def destroy
    UserLocation.delete_all
    flash[:success]
  end
  
  private 
    def user_location_param
      params.require(:user_location).permit(:uid, :event_id, :note, :lat, :lng, :created_at, :accuracy, :speed, :altitude, :heading, :num_updates, :significant_update, :battery_lvl, :timestamp)
    end
end

