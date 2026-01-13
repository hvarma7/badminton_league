class LeaderboardController < ApplicationController
  def index
    @players = Player.order(wins: :desc)
  end
end
