class TeamsController < ApplicationController
  def index
    @teams = Team.order(:name).page(params[:page]).per(30)
  end

  def show
    @team = Team.find(params[:id])
    @matches = @team.all_matches.order(match_date: :desc).page(params[:page]).per(20)
  end
end
