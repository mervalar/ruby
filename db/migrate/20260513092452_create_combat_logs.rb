class CreateCombatLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :combat_logs do |t|
      t.references :character, null: false, foreign_key: true
      t.references :npc, null: false, foreign_key: true
      t.string :outcome
      t.integer :rounds_played

      t.timestamps
    end
  end
end
