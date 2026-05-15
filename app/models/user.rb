class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  # 0 = player, 1 = game_master
  enum :role, { player: 0, game_master: 1 }, default: :player

  has_many :characters, dependent: :destroy
  has_many :game_sessions, dependent: :destroy

  def master?
    game_master?
  end
end
