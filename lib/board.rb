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
