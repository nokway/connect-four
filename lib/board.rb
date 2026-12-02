# frozen_string_literal: true

require 'byebug'
require_relative './populate_board'
# Class for handling board
class BoardClass
  include Populate_board
  attr_accessor :board_array

  def initialize
    @board_array = nil_converted
  end

  def place(color, x_val, y_val, board_array = self.board_array)
    board_array[x_val][y_val] = color
  end

  def won_row_red?(board_array = self.board_array)
    case board_array
    in [*, [*, 'Red', 'Red', 'Red', 'Red', *], *]
      true
    end
  end

  # Could try grouping the won methods under a class or module and having one won method in board

  def won_row_blue?(board_array = self.board_array)
    case board_array
    in [*, [*, 'Blue', 'Blue', 'Blue', 'Blue', *], *]
      true
    end
  end

  def down_right_four?(x_arg, y_arg, board_array, color)
    board_array[x_arg + 1][y_arg - 1] == color && board_array[x_arg + 2][y_arg - 2] == color && board_array[x_arg + 3][y_arg - 3] == color
  end

  def straight_down?(x_arg, y_arg, board_array, color)
    board_array[x_arg][y_arg - 1] == color && board_array[x_arg][y_arg - 2] == color && board_array[x_arg][y_arg - 3] == color
  end

  def down_left_four?(x_arg, y_arg, board_array, color)
    board_array[x_arg - 1][y_arg - 1] == color && board_array[x_arg - 2][y_arg - 2] == color && board_array[x_arg - 3][y_arg - 3] == color
  end

  def won_column?(color, column)
    5.downto(3) do |y|
      next unless board_array[column][y]

      break if straight_down?(column, y, board_array, color)

      return false
    end
    true
  end

  def won_downright?(color)
    (0..3).each do |x|
      5.downto(3) do |y|
        next unless board_array[x][y] == color

        return down_right_four?(x, y, board_array, 'Red')
      end
    end
  end

  def won_downleft?(color)
    6.downto(3) do |x|
      5.downto(3) do |y|
        next unless board_array[x][y] == color

        return down_left_four?(x, y, board_array, 'Red')
      end
    end
  end
end

# I want to be able to see if there is down right by doing,
# by seeing directly if that pattern of down right exists  with accessing row and column in board array
# [
# [1, 2, 3], # this is showing the values of the Y axis, so that we get the right column when doing board[x, y]
# [4, 5, 6]
# ]
#
#

# *, 'Red', 'Red', 'Red', 'Red', *
