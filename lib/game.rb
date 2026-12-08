require_relative 'board'
require_relative 'player'
require_relative 'won'


class GameClass

  attr_accessor :won_manager, :board_manager

  def initialize
    @board_manager = BoardClass.new 
    @won_manager = WonGame.new
  end

  def won_any_red?(won_manager, board_manager)
    return true if 
      won_manager.won_row_red?(board_manager.board_array) ||
      won_manager.won_downleft?('Red', board_manager.board_array) ||
      won_manager.won_downright?('Red', board_manager.board_array)
    end
  end

  def play 
    # get input 
    # Check validity
    # Place
    # switch players
    # Repeat untill won 
    # 
    until 
  end
end
