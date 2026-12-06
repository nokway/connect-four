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

  def valid_move?(x_val, y_val, board_array)
    p board_array
    # return false if %w[Red Blue].any? { |v| board_array[x_val][y_val] = v }
    return false if %w[Red Blue].include?(board_array[x_val][y_val])

    true
  end
end
