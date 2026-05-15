class CharacterQuestsController < ApplicationController
  before_action :set_character_quest

  def step
    @current_step = @character_quest.current_quest_step
    unless @current_step
      redirect_to claim_reward_character_quest_path(@character_quest)
      return
    end
    @riddle = @current_step.riddle
    @npc = @current_step.npc
  end

  def answer_riddle
    @current_step = @character_quest.current_quest_step
    @riddle = @current_step&.riddle
    selected = RiddleAnswer.find_by(id: params[:riddle_answer_id], riddle: @riddle)

    if selected&.is_correct
      advance_step("Correct! Well answered, brave soul.")
    else
      redirect_to step_character_quest_path(@character_quest), alert: "Wrong answer. Try again!"
    end
  end

  def complete_step
    advance_step("Step completed after battle!")
  end

  def claim_reward
    @character_quest.update!(status: "completed")
    @character_quest.character.add_experience(200)
    @reward_item = Equipment.all.sample
    if @reward_item
      @character_quest.character.character_inventories.find_or_create_by(equipment: @reward_item)
    end
    @character = @character_quest.character
  end

  private

  def set_character_quest
    character_ids = current_user.characters.pluck(:id)
    @character_quest = CharacterQuest.joins(:character)
      .where(characters: { user_id: current_user.id })
      .find_by(id: params[:id])
    redirect_to characters_path, alert: "Quest not found." unless @character_quest
  end

  def advance_step(message = "Step completed!")
    xp = @character_quest.current_quest_step&.xp_reward || 20
    @character_quest.character.add_experience(xp)
    next_step = @character_quest.current_step + 1
    total_steps = @character_quest.quest.quest_steps.count
    if next_step > total_steps
      redirect_to claim_reward_character_quest_path(@character_quest), notice: "Quest complete!"
    else
      @character_quest.update!(current_step: next_step)
      redirect_to step_character_quest_path(@character_quest), notice: message
    end
  end
end
