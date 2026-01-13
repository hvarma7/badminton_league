class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player", foreign_key: :winner_id, counter_cache: :wins
  belongs_to :loser, class_name: "Player", foreign_key: :loser_id, counter_cache: :losses

  validate :players_exist, :players_are_different, on: %i[create]

  private

  # Check if the player exists or not
  def players_exist
    errors.add(:winner, "must exist") unless Player.exists?(winner_id)
    errors.add(:loser, "must exist")  unless Player.exists?(loser_id)
  end

  # Check if winner and loser are different
  # There can't be same player as both winner or viceversa
  def players_are_different
    if winner_id.present? && loser_id.present? && winner_id == loser_id
      errors.add(:base, "Winner and loser must be different players")
    end
  end
end
