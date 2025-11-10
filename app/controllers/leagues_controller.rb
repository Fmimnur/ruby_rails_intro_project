class LeaguesController < ApplicationController
  def index
    @leagues = League.all
  end

  def show
    @league = League.find(params[:id])
    @matches = @league.matches.order(match_date: :desc).page(params[:page]).per(20)
  end
end
