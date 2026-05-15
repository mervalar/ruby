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

ActiveRecord::Schema[7.2].define(version: 2026_05_13_092453) do
  create_table "character_inventories", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "equipment_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_inventories_on_character_id"
    t.index ["equipment_id"], name: "index_character_inventories_on_equipment_id"
  end

  create_table "character_quests", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "quest_id", null: false
    t.string "status"
    t.integer "current_step"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_character_quests_on_character_id"
    t.index ["quest_id"], name: "index_character_quests_on_quest_id"
  end

  create_table "characters", force: :cascade do |t|
    t.string "name"
    t.integer "level"
    t.integer "experience"
    t.integer "hp"
    t.integer "strength"
    t.integer "hat_item_id"
    t.integer "weapon_item_id"
    t.integer "shield_item_id"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_characters_on_user_id"
  end

  create_table "combat_logs", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "npc_id", null: false
    t.string "outcome"
    t.integer "rounds_played"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_combat_logs_on_character_id"
    t.index ["npc_id"], name: "index_combat_logs_on_npc_id"
  end

  create_table "equipment", force: :cascade do |t|
    t.string "name"
    t.string "item_type"
    t.integer "hp_bonus"
    t.integer "strength_bonus"
    t.integer "xp_bonus"
    t.text "description"
    t.string "image_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "game_sessions", force: :cascade do |t|
    t.string "name"
    t.integer "user_id", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_game_sessions_on_user_id"
  end

  create_table "npcs", force: :cascade do |t|
    t.integer "quest_step_id", null: false
    t.string "name"
    t.integer "hp"
    t.integer "strength"
    t.string "avatar_url"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["quest_step_id"], name: "index_npcs_on_quest_step_id"
  end

  create_table "quest_steps", force: :cascade do |t|
    t.integer "quest_id", null: false
    t.integer "order_number"
    t.text "description"
    t.integer "xp_reward"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["quest_id"], name: "index_quest_steps_on_quest_id"
  end

  create_table "quests", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.boolean "is_active"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "riddle_answers", force: :cascade do |t|
    t.integer "riddle_id", null: false
    t.string "answer_text"
    t.boolean "is_correct"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["riddle_id"], name: "index_riddle_answers_on_riddle_id"
  end

  create_table "riddles", force: :cascade do |t|
    t.integer "quest_step_id", null: false
    t.text "question"
    t.string "correct_answer"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["quest_step_id"], name: "index_riddles_on_quest_step_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "character_inventories", "characters"
  add_foreign_key "character_inventories", "equipment"
  add_foreign_key "character_quests", "characters"
  add_foreign_key "character_quests", "quests"
  add_foreign_key "characters", "users"
  add_foreign_key "combat_logs", "characters"
  add_foreign_key "combat_logs", "npcs"
  add_foreign_key "game_sessions", "users"
  add_foreign_key "npcs", "quest_steps"
  add_foreign_key "quest_steps", "quests"
  add_foreign_key "riddle_answers", "riddles"
  add_foreign_key "riddles", "quest_steps"
end
