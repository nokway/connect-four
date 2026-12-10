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

  def valid_move?(x_val, y_val, board_array, input_array)
    return false unless x_val && y_val

    return false if %w[Red Blue].include?(board_array[x_val][y_val])

    case input_array
    in [Integer, Integer]
      true
    end
    # return false if %w[Red Blue].any? { |v| board_array[x_val][y_val] = v }
  end

  def take_y_zero(board_array)
    new_arr = []
    board_array.each do |v|
      new_arr.push(v[0])
    end
    new_arr
  end

  def transform_y_array(new_arr)
    clone = new_arr.clone
    clone.each_with_index do |v, i|
      clone[i] = i if v != 'Red' && v != 'Blue'
    end
    clone
  end

  def add_y_to_beginning(board_array, clone)
    display_clone = board_array.clone
    clone.each_with_index do |v, i|
      display_clone[i][0] = v
    end
    display_clone
  end

  def display(board_array)
    new_arr = take_y_zero(board_array)
    clone = transform_y_array(new_arr)

    new_b = add_y_to_beginning(board_array, clone)

    # from 5 down to 0
    # from 0 to 6
    # puts the current row
    # puts newline
    5.downto(0) do |row|
      (0..6).each do |x|
        print "    #{new_b[x][row]} "
      end
      p '\n'
    end
  end
end
