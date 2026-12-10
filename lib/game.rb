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
    byebug
    true if

      won_manager.won_column?(board_manager.board_array, color) ||
      won_manager.won_downleft?(color, board_manager.board_array) ||
      won_manager.won_downright?(color, board_manager.board_array) ||
      won_manager.won_row?(color, board_manager.board_array)
  end

  def handle_input
    loop do
      input = player_manager.input

      return input if board_manager.valid_move?(input[0], input[1], board_manager.board_array, input) == true

      next
    end
  end

  def all_taken?
    board_manager.board_array.all? do |v|
      v.all? { |item| %w[Red Blue].include?(item) }
    end
  end

  def play # rubocop:disable Metrics/AbcSize
    until won_any?(player_manager.current_player, board_manager) || all_taken?
      board_manager.display(board_manager.board_array)
      p board_manager.board_array
      choice = handle_input
      board_manager.place(player_manager.current_player, choice[0], choice[1], board_manager.board_array)
      player_manager.switch_players
    end
    if won_any?(player_manager.current_player, board_manager)
      puts "#{player_manager.current_player} won"
    else
      puts 'board was full'
    end
  end
end

newgame = GameClass.new
newgame.play
