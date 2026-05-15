class CreateQuestSteps < ActiveRecord::Migration[7.2]
  def change
    create_table :quest_steps do |t|
      t.references :quest, null: false, foreign_key: true
      t.integer :order_number
      t.text :description
      t.integer :xp_reward

      t.timestamps
    end
  end
end
