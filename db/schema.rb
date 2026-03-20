# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_03_19_232125) do
  create_table "asset_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "features", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "park_assets", force: :cascade do |t|
    t.integer "asset_type_id", null: false
    t.datetime "created_at", null: false
    t.integer "park_id", null: false
    t.datetime "updated_at", null: false
    t.index ["asset_type_id"], name: "index_park_assets_on_asset_type_id"
    t.index ["park_id"], name: "index_park_assets_on_park_id"
  end

  create_table "park_features", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "feature_id", null: false
    t.integer "park_id", null: false
    t.datetime "updated_at", null: false
    t.index ["feature_id"], name: "index_park_features_on_feature_id"
    t.index ["park_id"], name: "index_park_features_on_park_id"
  end

  create_table "parks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "external_id"
    t.string "image_path"
    t.string "image_url"
    t.string "location_description"
    t.string "neighbourhood"
    t.string "park_category"
    t.string "park_name"
    t.string "photographer_name"
    t.string "photographer_url"
    t.text "polygon"
    t.float "total_area_in_hectares"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "park_assets", "asset_types"
  add_foreign_key "park_assets", "parks"
  add_foreign_key "park_features", "features"
  add_foreign_key "park_features", "parks"
end
