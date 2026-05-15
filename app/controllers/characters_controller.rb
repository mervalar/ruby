class CharactersController < ApplicationController
  before_action :set_character, only: [:show, :edit, :update, :destroy, :dashboard, :equip, :unequip, :distribute_points]

  def index
    @characters = current_user.characters
  end

  def show
  end

  def dashboard
    @active_quest = @character.character_quests.find_by(status: "in_progress")
    @available_quests = Quest.where(is_active: true)
      .where.not(id: @character.character_quests.select(:quest_id))
  end

  def new
    @character = current_user.characters.build
  end

  def create
    @character = current_user.characters.build(character_params)
    @character.level = 1
    @character.experience = 0
    @character.hp = 10
    @character.strength = 10
    if @character.save
      redirect_to dashboard_character_path(@character), notice: "Your hero has been born!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @character.update(character_params)
      redirect_to dashboard_character_path(@character), notice: "Character updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @character.destroy
    redirect_to characters_path, notice: "Character deleted."
  end

  def equip
    slot = params[:slot]
    item_id = params[:equipment_id]
    column = "#{slot}_item_id"
    if %w[hat weapon shield].include?(slot)
      @character.update(column => item_id)
      redirect_to inventory_path(@character), notice: "Item equipped!"
    else
      redirect_to inventory_path(@character), alert: "Invalid slot."
    end
  end

  def unequip
    slot = params[:slot]
    column = "#{slot}_item_id"
    if %w[hat weapon shield].include?(slot)
      @character.update(column => nil)
      redirect_to inventory_path(@character), notice: "Item unequipped."
    end
  end

  def distribute_points
    hp_points = params[:hp_points].to_i
    strength_points = params[:strength_points].to_i
    total = hp_points + strength_points
    if total <= 10
      @character.update(hp: @character.hp + hp_points, strength: @character.strength + strength_points)
      redirect_to dashboard_character_path(@character), notice: "Points distributed!"
    else
      redirect_to dashboard_character_path(@character), alert: "You can only spend 10 points."
    end
  end

  private

  def set_character
    @character = current_user.characters.find(params[:id])
  end

  def character_params
    params.require(:character).permit(:name)
  end
end
