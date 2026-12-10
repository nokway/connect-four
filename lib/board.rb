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

  def display(board_array)
    5.downto(0) do |y|
      board_array.each_with_index do |array, index|
        print " #{array[y]}"
      end
      puts '\n'
    end

    # display all elements in board array who have y value 5
    # new line
    # display all elemtns who have y value 4
    # downto 0
  end
end

newBoard = BoardClass.new
newBoard.display(newBoard.board_array)
