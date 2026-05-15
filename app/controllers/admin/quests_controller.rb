class Admin::QuestsController < Admin::BaseController
  before_action :set_quest, only: [:show, :edit, :update, :destroy]

  def index
    @quests = Quest.includes(:quest_steps).all
  end

  def show
    @steps = @quest.quest_steps.order(:order_number)
  end

  def new
    @quest = Quest.new
  end

  def create
    @quest = Quest.new(quest_params)
    if @quest.save
      redirect_to admin_quest_path(@quest), notice: "Quest created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @quest.update(quest_params)
      redirect_to admin_quest_path(@quest), notice: "Quest updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @quest.destroy
    redirect_to admin_quests_path, notice: "Quest deleted."
  end

  private

  def set_quest
    @quest = Quest.find(params[:id])
  end

  def quest_params
    params.require(:quest).permit(:name, :description, :is_active)
  end
end
