# frozen_string_literal: true

# Player class
class PlayerClass
  attr_accessor :current_player_id, :players

  def initialize
    @players = [['Red'], ['Blue']]
    @current_player_id = 0
  end

  def input
    gets.chomp
  end

  def current_player
    players[current_player_id][0]
  end

  def switch_players
    players[1 - current_player_id][0]
  end
end
