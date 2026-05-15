class Admin::RiddlesController < Admin::BaseController
  before_action :set_quest_step

  def new
    @riddle = @quest_step.build_riddle
    3.times { @riddle.riddle_answers.build }
  end

  def create
    @riddle = @quest_step.build_riddle(riddle_params)
    if @riddle.save
      redirect_to admin_quest_path(@quest_step.quest), notice: "Riddle created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @riddle = @quest_step.riddle
    3.times { @riddle.riddle_answers.build } if @riddle.riddle_answers.count < 2
  end

  def update
    @riddle = @quest_step.riddle
    if @riddle.update(riddle_params)
      redirect_to admin_quest_path(@quest_step.quest), notice: "Riddle updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @quest_step.riddle&.destroy
    redirect_to admin_quest_path(@quest_step.quest), notice: "Riddle removed."
  end

  private

  def set_quest_step
    @quest_step = QuestStep.find(params[:quest_step_id])
  end

  def riddle_params
    params.require(:riddle).permit(:question, riddle_answers_attributes: [:id, :answer_text, :is_correct, :_destroy])
  end
end
