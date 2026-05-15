class RiddleAnswer < ApplicationRecord
  belongs_to :riddle

  validates :answer_text, presence: true
end
