class MatchesController < ApplicationController
  def new
    @players = Player.all
    @match = Match.new
  end

  def create
    @match = Match.new(match_params)
    if @match.save
      redirect_to leaderboard_path, notice: "Match recorded"
    else
      @players = Player.all
      flash.now[:alert] = @match.errors.full_messages.to_sentence
      render :new
    end
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
