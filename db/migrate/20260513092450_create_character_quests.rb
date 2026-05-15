class CreateCharacterQuests < ActiveRecord::Migration[7.2]
  def change
    create_table :character_quests do |t|
      t.references :character, null: false, foreign_key: true
      t.references :quest, null: false, foreign_key: true
      t.string :status
      t.integer :current_step

      t.timestamps
    end
  end
end
