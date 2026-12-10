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
    else
      false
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
    display_clone = board_array.map(&:clone)
    clone.each_with_index do |v, i|
      display_clone[i][0] = v
    end
    display_clone
  end

  def display(board_array)
    new_arr = take_y_zero(board_array)
    clone = transform_y_array(new_arr) # Reason for this is because we are using numbersssssssss so we must have something that has the same spacing as a number or repalce the numbers

    new_b = add_y_to_beginning(board_array, clone)
    new_b.each_with_index do |array, outer_index|
      array.each_with_index do |value, inner_index|
        if value == 'Red'
          new_b[outer_index][inner_index] = '🔴' # Reason for this is because we are using numbersssssssss so we must have something that has the same spacing as a number or repalce the numbers
        elsif value == 'Blue'
          new_b[outer_index][inner_index] = '🔵'
        elsif [0, 1, 2, 3, 4, 5, 6, 7].include?(value)
          new_b[outer_index][inner_index] = '⚫'
        end
      end
    end

    # from 5 down to 0
    # from 0 to 6
    # puts the current row
    # puts newline
    5.downto(0) do |row|
      (0..6).each do |x|
        print "   | #{new_b[x][row]}"
      end
      puts ''
      puts ' +---+---+---+---+---+---+---+'
    end
  end
end
