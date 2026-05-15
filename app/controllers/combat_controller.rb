class CombatController < ApplicationController
  before_action :set_combat_context

  def show
    # initialize combat state in session
    session[:combat] ||= {
      character_id: @character.id,
      npc_id: @npc.id,
      character_quest_id: @character_quest.id,
      character_hp: @character.total_hp,
      npc_hp: @npc.hp,
      log: []
    }
    @combat = session[:combat]
  end

  def attack
    @combat = session[:combat]
    return redirect_to characters_path if @combat.nil?

    char_dmg = @character.total_strength
    npc_dmg = @npc.strength

    # Player attacks first
    @combat["npc_hp"] -= char_dmg
    @combat["log"] << "You deal #{char_dmg} damage to #{@npc.name}."

    if @combat["npc_hp"] <= 0
      handle_victory
      return
    end

    # NPC attacks back
    @combat["character_hp"] -= npc_dmg
    @combat["log"] << "#{@npc.name} deals #{npc_dmg} damage to you."

    if @combat["character_hp"] <= 0
      handle_defeat
      return
    end

    session[:combat] = @combat
    redirect_to combat_path(id: @character_quest.id, npc_id: @npc.id)
  end

  private

  def set_combat_context
    @character_quest = CharacterQuest.joins(:character)
      .where(characters: { user_id: current_user.id })
      .find_by(id: params[:id])
    @character = @character_quest&.character
    @npc = Npc.find_by(id: params[:npc_id] || session.dig(:combat, "npc_id"))
    redirect_to characters_path, alert: "Combat context not found." unless @character && @npc
  end

  def handle_victory
    session[:combat] = nil
    CombatLog.create!(character: @character, npc: @npc, outcome: "victory", rounds_played: 1)
    redirect_to complete_step_character_quest_path(@character_quest), notice: "Victory! #{@npc.name} is defeated."
  end

  def handle_defeat
    session[:combat] = nil
    CombatLog.create!(character: @character, npc: @npc, outcome: "defeat", rounds_played: 1)
    # reset character HP to minimum 1
    redirect_to dashboard_character_path(@character), alert: "Defeated... Rest and try again, hero."
  end
end
