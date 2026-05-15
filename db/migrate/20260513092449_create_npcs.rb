class CreateNpcs < ActiveRecord::Migration[7.2]
  def change
    create_table :npcs do |t|
      t.references :quest_step, null: false, foreign_key: true
      t.string :name
      t.integer :hp
      t.integer :strength
      t.string :avatar_url
      t.text :description

      t.timestamps
    end
  end
end
