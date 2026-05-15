class CreateCharacters < ActiveRecord::Migration[7.2]
  def change
    create_table :characters do |t|
      t.string :name
      t.integer :level
      t.integer :experience
      t.integer :hp
      t.integer :strength
      t.integer :hat_item_id
      t.integer :weapon_item_id
      t.integer :shield_item_id
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
