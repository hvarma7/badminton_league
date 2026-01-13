class Player < ApplicationRecord
  # Associations
  has_many :won_matches, class_name: "Match", foreign_key: "winner_id", dependent: :destroy
  has_many :lost_matches, class_name: "Match", foreign_key: "loser_id", dependent: :destroy
  # Validations
  validates :name, presence: true, length: { minimum: 4, maximum: 30 }
  validates :nickname, presence: true, uniqueness: true, length: { minimum: 4, maximum: 30 }
  # Callbacks
end
