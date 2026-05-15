class InventoryController < ApplicationController
  def index
    @character = current_user.characters.find(params[:character_id])
    @inventory = @character.character_inventories.includes(:equipment)
    @hats = @inventory.select { |ci| ci.equipment.item_type == "hat" }
    @weapons = @inventory.select { |ci| ci.equipment.item_type == "weapon" }
    @shields = @inventory.select { |ci| ci.equipment.item_type == "shield" }
  end
end
