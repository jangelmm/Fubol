class PlayersController < ApplicationController
  before_action :set_team
  def new
    @player = @team.players.build
  end

  def create
    @player = @team.players.build(player_params)
    if @player.save
      redirect_to @team, notice: "#{@player.name} agregado al equipo"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @player = @team.players.find(params[:id])
    @player.destroy
    redirect_to @team, notice: "Jugador eliminado"
  end

  private
  def set_team
    @team = Team.find(params[:team_id])
  end

  def player_params
    params.require(:player).permit(:name, :number, :position)
  end
end
