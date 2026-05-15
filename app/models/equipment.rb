class Equipment < ApplicationRecord
  has_many :character_inventories, dependent: :destroy
  has_many :characters, through: :character_inventories

  # hat, weapon, shield
  validates :item_type, inclusion: { in: %w[hat weapon shield] }
  validates :name, presence: true
end
