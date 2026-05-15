class Quest < ApplicationRecord
  has_many :quest_steps, -> { order(:order_number) }, dependent: :destroy
  has_many :character_quests, dependent: :destroy
  has_many :characters, through: :character_quests

  validates :name, presence: true
end
