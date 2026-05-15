class QuestStep < ApplicationRecord
  belongs_to :quest
  has_one :riddle, dependent: :destroy
  has_one :npc, dependent: :destroy

  validates :description, presence: true
  validates :order_number, presence: true, numericality: { greater_than: 0 }
end
