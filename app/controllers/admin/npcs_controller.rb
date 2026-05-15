class Admin::NpcsController < Admin::BaseController
  before_action :set_npc, only: [:edit, :update, :destroy]

  def index
    @npcs = Npc.includes(:quest_step).all
  end

  def new
    @npc = Npc.new
    @quest_steps = QuestStep.all
  end

  def create
    @npc = Npc.new(npc_params)
    if @npc.save
      redirect_to admin_npcs_path, notice: "NPC created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @quest_steps = QuestStep.all
  end

  def update
    if @npc.update(npc_params)
      redirect_to admin_npcs_path, notice: "NPC updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @npc.destroy
    redirect_to admin_npcs_path, notice: "NPC deleted."
  end

  private

  def set_npc
    @npc = Npc.find(params[:id])
  end

  def npc_params
    params.require(:npc).permit(:name, :hp, :strength, :avatar_url, :description, :quest_step_id)
  end
end
