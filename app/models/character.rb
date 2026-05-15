class Character < ApplicationRecord
  belongs_to :user
  has_many :character_quests, dependent: :destroy
  has_many :quests, through: :character_quests
  has_many :character_inventories, dependent: :destroy
  has_many :equipments, through: :character_inventories
  has_many :combat_logs, dependent: :destroy

  belongs_to :hat_item, class_name: "Equipment", optional: true, foreign_key: :hat_item_id
  belongs_to :weapon_item, class_name: "Equipment", optional: true, foreign_key: :weapon_item_id
  belongs_to :shield_item, class_name: "Equipment", optional: true, foreign_key: :shield_item_id

  validates :name, presence: true
  validates :level, numericality: { greater_than: 0 }

  # Total stats including equipped items
  def total_hp
    base = hp
    base += hat_item.hp_bonus if hat_item
    base += weapon_item.hp_bonus if weapon_item
    base += shield_item.hp_bonus if shield_item
    base
  end

  def total_strength
    base = strength
    base += hat_item.strength_bonus if hat_item
    base += weapon_item.strength_bonus if weapon_item
    base += shield_item.strength_bonus if shield_item
    base
  end

  def xp_multiplier
    bonus = 0
    bonus += hat_item.xp_bonus if hat_item
    bonus += weapon_item.xp_bonus if weapon_item
    bonus += shield_item.xp_bonus if shield_item
    1 + (bonus / 100.0)
  end

  # XP needed to level up (100 * level)
  def xp_to_next_level
    level * 100
  end

  def level_up!
    self.level += 1
    self.experience = 0
    save!
  end

  def add_experience(amount)
    total = (amount * xp_multiplier).to_i
    self.experience += total
    level_up! if experience >= xp_to_next_level
    save!
    total
  end
end
