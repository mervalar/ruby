class Admin::DashboardController < Admin::BaseController

  def index
    @quests_count = Quest.count
    @characters_count = Character.count
    @active_quests = CharacterQuest.where(status: "in_progress").includes(:character, :quest)
    @equipment_count = Equipment.count
    @users_count = User.count
  end
end
