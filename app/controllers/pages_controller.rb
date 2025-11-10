class PagesController < ApplicationController
  def home
    @total_leagues = League.count
    @total_teams = Team.count
    @total_matches = Match.count
    @recent_matches = Match.order(match_date: :desc).limit(10)
  end

  def about
    @leagues = League.all
  end
end
