class Admin::QuestStepsController < Admin::BaseController
  before_action :set_quest
  before_action :set_step, only: [:edit, :update, :destroy]

  def new
    @step = @quest.quest_steps.build
  end

  def create
    @step = @quest.quest_steps.build(step_params)
    if @step.save
      redirect_to admin_quest_path(@quest), notice: "Step added!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @step.update(step_params)
      redirect_to admin_quest_path(@quest), notice: "Step updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @step.destroy
    redirect_to admin_quest_path(@quest), notice: "Step deleted."
  end

  private

  def set_quest
    @quest = Quest.find(params[:quest_id])
  end

  def set_step
    @step = @quest.quest_steps.find(params[:id])
  end

  def step_params
    params.require(:quest_step).permit(:description, :order_number, :xp_reward)
  end
end
