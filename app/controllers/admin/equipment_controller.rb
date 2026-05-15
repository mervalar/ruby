class Admin::EquipmentController < Admin::BaseController
  before_action :set_equipment, only: [:edit, :update, :destroy]

  def index
    @equipment = Equipment.all
  end

  def new
    @equipment = Equipment.new
  end

  def create
    @equipment = Equipment.new(equipment_params)
    if @equipment.save
      redirect_to admin_equipment_index_path, notice: "Equipment created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @equipment.update(equipment_params)
      redirect_to admin_equipment_index_path, notice: "Equipment updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @equipment.destroy
    redirect_to admin_equipment_index_path, notice: "Equipment deleted."
  end

  private

  def set_equipment
    @equipment = Equipment.find(params[:id])
  end

  def equipment_params
    params.require(:equipment).permit(:name, :item_type, :hp_bonus, :strength_bonus, :xp_bonus, :description, :image_url)
  end
end
