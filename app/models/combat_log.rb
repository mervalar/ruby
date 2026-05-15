class CombatLog < ApplicationRecord
  belongs_to :character
  belongs_to :npc

  # victory, defeat
  validates :outcome, inclusion: { in: %w[victory defeat] }
end
