# frozen_string_literal: true

require 'byebug'
# Class for handling board
class BoardClass
  attr_accessor :board_array

  def initialize
    @board_array = []
  end

  def place(color, x_val, y_val, board_hash = board_array)
    board_array.push [color, x_val, y_val]
  end

  def array_coordinates(row_number, color, board = board_array)
    new_arr = []

    board.each do |v|
      next if v[0] != color

      new_arr.push(v[1, 2]) if v[2] == row_number
    end

    new_arr
  end

  def filter(coordinates_array)
    coordinates_array.map { |e| e[0] }
  end

  def exists_downright(x, y, board_array)
    elm = board_array.find { |v| v[1, 2] == [x, y] }
    result =
      board_array.any? { |v| v[1, 2] == [elm[1 + 1], elm[2 + 1]] }
  end

  def find_downright(board_array)
    # Do a double loop with 4 on the outer from 0 and 3 on the inner from 0
    if board_array.any? { |v| [0, 1, 2, 3].include?(v[1]) && [0, 1, 2].include?(v[2]) }
      result = board_array.any? {|x| x[1] == }
    end
    # any element in board array who has the x as the outer and y as the inner
    #  new method to find the special down right on it,
    #  if it returns true then return, else continue then on the outside of that we just return false cuz nothing was found
    #
  end

  def find_row_pattern(array_coordinates)
    case array_coordinates
    in [1, 2, 3, 4, *]
      return true
    in [*, 2, 3, 4, 5, _, _, _]
      return true
    in [*, 3, 4, 5, 6, _]
      return true
    in [*, 4, 5, 6, 7]
      return true
    end
    false
  end
end

# I want to be able to see if there is down right by doing, 
# by seeing directly if that pattern of down right exists  with accessing row and column in board array 
#[
#[1, 2, 3], # this is showing the values of the Y axis, so that we get the right column when doing board[x, y]
#[4, 5, 6]
# ]