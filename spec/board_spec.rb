require_relative '../lib/board'
describe BoardClass do
  describe '#place' do
    subject(:board_place) { described_class.new }

    context 'when placing in a position' do
      it 'updates the position dictionary' do
        expected_array = [['Red', 1, 1]]
        expect { board_place.place('Red', 1, 1) }.to change { board_place.board_array }.to(expected_array)
      end
    end
  end
  describe '#array of coordinates' do
    subject(:board_coordinates) { described_class.new }
    context 'when first row is full of Red do ' do
      it 'puts each coordinate of row into new array' do
        board_coordinates.place('Red', 1, 1)
        board_coordinates.place('Red', 2, 1)
        board_coordinates.place('Red', 3, 1)
        board_coordinates.place('Red', 4, 1)
        board_coordinates.place('Red', 5, 1)
        board_coordinates.place('Red', 6, 1)
        board_coordinates.place('Red', 7, 1)

        row_number = 1
        expeced_array = [[1, 1], [2, 1], [3, 1], [4, 1], [5, 1], [6, 1], [7, 1]]
        expect(board_coordinates.array_coordinates(row_number, 'Red')).to eq(expeced_array)
      end
    end
  end

  describe '#filter array of coordinates' do
    subject(:board_filter) { described_class.new }
    context 'when we have the row of 2' do
      it 'it removes all the y values' do
        board_filter.place('Red', 1, 2)
        board_filter.place('Red', 2, 2)
        board_filter.place('Red', 3, 2)
        board_filter.place('Red', 4, 2)
        board_filter.place('Red', 5, 2)
        board_filter.place('Red', 6, 2)
        board_filter.place('Red', 7, 2)

        row_number = 2
        array_coords = board_filter.array_coordinates(row_number, 'Red')
        expected_filter = [1, 2, 3, 4, 5, 6, 7]

        expect(board_filter.filter(array_coords)).to eq(expected_filter)
      end
    end
  end

  describe '#find pattern of row' do
    subject(:board_pattern) { described_class.new }
    context 'when pattern 1234 is present' do
      it 'returns true' do
        board_pattern.place('Red', 1, 1)
        board_pattern.place('Red', 2, 1)
        board_pattern.place('Red', 3, 1)
        board_pattern.place('Red', 4, 1)

        row_number = 1
        array_coords = board_pattern.array_coordinates(row_number, 'Red')
        new_coords = board_pattern.filter(array_coords)
        expect(board_pattern.find_row_pattern(new_coords)).to eq(true) # Alternative would be to return 1234 but that prolly isnt necessary

        # we could have a big array of patterns on row, and see if any is found, for example
        # [[1, 2, 3, 4], [2, 3, 4, 5]] etc...
      end
    end
  end

  describe '#find_down_right' do
    subject(:board_downright) { described_class.new }
    context 'when there is down right pattern on [0, 3]' do
      it 'returns true' do
        board_pattern.place('Red', 0, 3)
        board_pattern.place('Red', 1, 2)
        board_pattern.place('Red', 2, 1)
        board_pattern.place('Red', 3, 0)

        board_array = board_array.instance_variable_get(:@board_array)

        expect(board_downright.find_downright(board_array)).to eq(true) # Row or nah?
      end
    end
  end

  describe '#convert to coordinate-system' do
    subject(:board_convert) { described_class.new }
    context 'when we have a unconverted array of elements and positions' do
      it 'converts it to coordinate system format' do
        expected_array = [%w[Red Red Red Red], [0, 1, 2, 3, 4, 5]]
      end
    end
  end
end

# How do we represent the board?
# {
#   "Red" => [1, 1]
# }
# LEts say its x, y so that means that 1, 1 represents 1 on the x axis and 1 on the y axis
# [4, 0, 0, 0, 0, 0, 0]
# [3, 0, 0, 0, 0]
# [2, 0, 0, 0, 0]
# [1, 0, 0, 0, 0]
# [0, 1, 2, 3, 4]
#
#
# implement valid checker
