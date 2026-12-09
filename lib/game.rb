require_relative 'board'
require_relative 'player'
require_relative 'won'
require 'pry'

class GameClass
  attr_accessor :won_manager, :board_manager, :player_manager

  def initialize(player_class = PlayerClass)
    @board_manager = BoardClass.new
    @won_manager = WonGame.new
    @player_manager = player_class.new
  end

  def won_any?(color, board_manager)
    true if
      won_manager.won_column?(board_manager.board_array, color) ||
      won_manager.won_downleft?(color, board_manager.board_array) ||
      won_manager.won_downright?(color, board_manager.board_array) ||
      won_manager.won_row?(color, board_manager.board_array)
  end

  def handle_input
    loop do
      input = player_manager.input
      return input if board_manager.valid_move?(input[0], input[1]) == true

      next
    end
  end

  def play
    until won_any?(player_manager.current_player, board_manager)
      choice = handle_input
      board_manager.place(player_manager.current_player, choice[0], choice[1], board_manager.board_array)
      player_manager.switch_players
    end
    puts "#{player_manager.current_player} won"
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
