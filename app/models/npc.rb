class Npc < ApplicationRecord
  belongs_to :quest_step
  has_many :combat_logs, dependent: :destroy

  validates :name, presence: true
  validates :hp, :strength, numericality: { greater_than: 0 }
end
