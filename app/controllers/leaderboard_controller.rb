class LeaderboardController < ApplicationController
  def index
    @players = Player
      .left_joins(:won_matches)
      .group("players.id")
      .order("COUNT(matches.id) DESC")
  end
end
