class Riddle < ApplicationRecord
  belongs_to :quest_step
  has_many :riddle_answers, dependent: :destroy

  accepts_nested_attributes_for :riddle_answers, allow_destroy: true

  def correct_answer
    riddle_answers.find_by(is_correct: true)
  end
end
