class CreateRiddleAnswers < ActiveRecord::Migration[7.2]
  def change
    create_table :riddle_answers do |t|
      t.references :riddle, null: false, foreign_key: true
      t.string :answer_text
      t.boolean :is_correct

      t.timestamps
    end
  end
end
