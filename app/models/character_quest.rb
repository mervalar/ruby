class CharacterQuest < ApplicationRecord
  belongs_to :character
  belongs_to :quest

  # not_started, in_progress, completed
  validates :status, inclusion: { in: %w[not_started in_progress completed] }

  def current_quest_step
    quest.quest_steps.find_by(order_number: current_step)
  end
end
