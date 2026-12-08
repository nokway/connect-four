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

  def handle_input
    loop do
      input = player_manager.input
      return input if board_manager.valid_move?(input[0], input[1]) == false

      next
    end
  end

  def play
    until 
    choice = handle_input
    board_manager.place(player_manager.current_player, choice[0], choice[1], board_manager.board_array)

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


# TODO:
# Remember the reason ww havwe color as an argument is so that we can get the color through the current player when we are checking if the player has won 