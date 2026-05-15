class QuestsController < ApplicationController
  before_action :set_character

  def index
    @quests = Quest.where(is_active: true)
    @character_quests = @character.character_quests.includes(:quest)
  end

  def show
    @quest = Quest.find(params[:id])
    @character_quest = @character.character_quests.find_by(quest: @quest)
  end

  def start
    @quest = Quest.find(params[:id])
    cq = @character.character_quests.create!(
      quest: @quest,
      status: "in_progress",
      current_step: 1
    )
    redirect_to step_character_quest_path(cq), notice: "Quest started! Good luck, hero."
  end

  private

  def set_character
    char_id = params[:character_id] || session[:active_character_id]
    if char_id
      session[:active_character_id] = char_id
      @character = current_user.characters.find(char_id)
    else
      @character = current_user.characters.first
    end
    redirect_to characters_path, alert: "Choose a character first." unless @character
  rescue ActiveRecord::RecordNotFound
    redirect_to characters_path, alert: "Character not found."
  end
end
