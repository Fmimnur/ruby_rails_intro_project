class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:league, :home_team, :away_team)
                    .order(match_date: :desc)
                    .page(params[:page]).per(25)
  end

  def show
    @match = Match.find(params[:id])
  end

  def search
    if params[:query].present?
      query = "%#{params[:query]}%"
      @matches = Match.joins(:home_team, :away_team)
                      .where("teams.name LIKE ? OR away_teams_matches.name LIKE ?", query, query)
                      .includes(:league, :home_team, :away_team)
                      .order(match_date: :desc)
                      .page(params[:page]).per(25)
    else
      @matches = Match.none
    end
  end
end
