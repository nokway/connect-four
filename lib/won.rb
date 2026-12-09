# frozen_string_literal: true

# Class determining whether game won or not
class WonGame
  def won_row_number?(color, board_array, row_number)
    # see if there is a match for any n
    # In each nested [] with indexes 0 to 3
    # see if that items [][this value] is equal to red
    board_array.each_with_index do |key, index|
      return true if [0, 1, 2, 3].include?(index) && (key[row_number] == color)
    end
    false
  end

  def won_row?(color, board_array)
    # For each row ranging from 0. to 5
    (0..5).each do |row|
      return true if won_row_number?(color, board_array, row)
    end
    false
  end

  def won_column?(board_array, color)
    if color == 'Red'
      won_column_red?(board_array)
    elsif color == 'Blue'
      won_column_blue?(board_array)
    end
  end

  def won_column_red?(board_array)
    case board_array
    in [*, [*, 'Red', 'Red', 'Red', 'Red', *], *]
      true
    else
      false
    end

  end

  def won_column_blue?(board_array)
    case board_array
    in [*, [*, 'Blue', 'Blue', 'Blue', 'Blue', *], *]
      true
    else
      false
    end
  end

  def down_right_four?(x_arg, y_arg, board_array, color)
    board_array[x_arg + 1][y_arg - 1] == color && board_array[x_arg + 2][y_arg - 2] == color && board_array[x_arg + 3][y_arg - 3] == color
  end

  def down_left_four?(x_arg, y_arg, board_array, color)
    board_array[x_arg - 1][y_arg - 1] == color && board_array[x_arg - 2][y_arg - 2] == color && board_array[x_arg - 3][y_arg - 3] == color
  end

  def won_downright?(color, board_array)
    (0..3).each do |x|
      5.downto(3) do |y|
        next unless board_array[x][y] == color

        return down_right_four?(x, y, board_array, 'Red')
      end
    end
  end

  def won_downleft?(color, board_array)
    6.downto(3) do |x|
      5.downto(3) do |y|
        next unless board_array[x][y] == color

        return down_left_four?(x, y, board_array, 'Red')
      end
    end
  end
end
