require_relative 'board'
require_relative 'player'
require_relative 'won'

class GameClass
  attr_accessor :won_manager, :board_manager

  def initialize
    @board_manager = BoardClass.new
    @won_manager = WonGame.new
    @player_manager = PlayerClass.new
  end

  def won_any_red?(won_manager, board_manager, player_input)
    true if
      won_manager.won_column_red?(board_manager.board_array) ||
      won_manager.won_downleft?('Red', board_manager.board_array) ||
      won_manager.won_downright?('Red', board_manager.board_array) ||
      won_manager.won_row_red?(board_manager.board_array, player_input[2])
  end

  def play
    choice = board_manager.valid_move?(player_manager.input)
  end
end

# should we have won any red or won any current player, in which case we would get the color itself manually throught he player id
# def play
# get input
# Check validity
# Place
# switch players
# Repeat untill won
#

# end
