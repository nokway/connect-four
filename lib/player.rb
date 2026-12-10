# frozen_string_literal: true

# Player class
class PlayerClass
  attr_accessor :current_player_id, :players

  def initialize
    @players = [['Red'], ['Blue']]
    @current_player_id = 0
  end

  def input
    gets.chomp.split.map(&:to_i)
  end

  def current_player
    players[current_player_id][0]
  end

  def switch_players
    self.current_player_id = 1 - current_player_id
  end
end

new_class = PlayerClass.new
new_class.switch_players
p new_class.current_player
