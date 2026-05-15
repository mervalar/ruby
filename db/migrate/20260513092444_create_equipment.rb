class CreateEquipment < ActiveRecord::Migration[7.2]
  def change
    create_table :equipment do |t|
      t.string :name
      t.string :item_type
      t.integer :hp_bonus
      t.integer :strength_bonus
      t.integer :xp_bonus
      t.text :description
      t.string :image_url

      t.timestamps
    end
  end
end
