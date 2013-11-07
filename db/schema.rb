# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20131107021952) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "authentications", force: true do |t|
    t.string   "provider"
    t.string   "uid"
    t.integer  "user_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "event_attendees", force: true do |t|
    t.integer  "event_id"
    t.integer  "user_id"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  add_index "event_attendees", ["event_id", "user_id"], name: "index_event_attendees_on_event_id_and_user_id", unique: true, using: :btree
  add_index "event_attendees", ["event_id"], name: "index_event_attendees_on_event_id", using: :btree
  add_index "event_attendees", ["user_id"], name: "index_event_attendees_on_user_id", using: :btree

  create_table "events", force: true do |t|
    t.integer  "user_id"
    t.string   "event_title"
    t.datetime "date"
    t.string   "organizer"
    t.string   "address"
    t.string   "city"
    t.string   "state"
    t.string   "zip"
    t.string   "event_type"
    t.string   "distance"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer  "category"
  end

  add_index "events", ["user_id", "date"], name: "index_events_on_user_id_and_date", using: :btree

  create_table "profiles", force: true do |t|
    t.string   "first_name"
    t.string   "last_name"
    t.integer  "phone_mobile"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "user_locations", force: true do |t|
    t.string   "uid"
    t.string   "note"
    t.decimal  "lat"
    t.decimal  "lng"
    t.integer  "accuracy"
    t.decimal  "speed"
    t.integer  "altitude"
    t.string   "heading"
    t.integer  "num_updates"
    t.boolean  "significant_update"
    t.decimal  "battery_lvl"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.datetime "timestamp"
    t.integer  "event_id"
  end

  create_table "users", force: true do |t|
    t.string   "first_name"
    t.string   "last_name"
    t.string   "email"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "salt"
    t.string   "encrypted_password"
    t.string   "used_email_addresses"
  end

  add_index "users", ["email"], name: "index_users_on_email", unique: true, using: :btree

end
