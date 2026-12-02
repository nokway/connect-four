require_relative '../lib/board'
describe BoardClass do
  describe '#place' do
    subject(:board_place) { described_class.new }

    context 'when placing in a position' do
      it 'updates the position dictionary' do
        board_place.place('Red', 1, 1)
        board_array = board_place.board_array
        added = board_array.any? { |v| board_array.index(v) == 1 && v.include?('Red') }

        expect(added).to eq(true)
      end
    end
  end
  describe '#won by row' do
    subject(:board_won_row) { described_class.new }
    context 'when second row has 4 red in a row ' do
      it 'returns true' do
        board_won_row.place('Red', 2, 2)
        board_won_row.place('Red', 2, 3)
        board_won_row.place('Red', 2, 4)
        board_won_row.place('Red', 2, 5)

        expect(board_won_row.won_row_red?).to eq(true)
      end
    end
  end

  describe '#won on down right' do
    subject(:board_down_right) { described_class.new }
    context 'when there is a down right win for red' do
      it 'returns true' do
        board_down_right.place('Red', 0, 5)
        board_down_right.place('Red', 1, 4)
        board_down_right.place('Red', 2, 3)
        board_down_right.place('Red', 3, 2)

        expect(board_down_right.won_downright?('Red')).to eq(true)
      end
    end
  end

  describe '#won on down left' do
    subject(:board_down_left) { described_class.new }
    context 'when there is a down left win for red ' do
      it 'returns true' do
        board_down_left.place('Red', 6, 5)
        board_down_left.place('Red', 5, 4)
        board_down_left.place('Red', 4, 3)
        board_down_left.place('Red', 3, 2)

        expect(board_down_left.won_downleft?('Red')).to eq(true)
      end
    end
  end

  describe '#won on column' do
    subject(:board_column) { described_class.new }
    context 'when four in row on 0:th column' do
      it 'returns true' do
        board_column.place('Red', 0, 5)
        board_column.place('Red', 0, 4)
        board_column.place('Red', 0, 3)
        board_column.place('Red', 0, 2)

        expect(board_column.won_column?('Red', 0)).to eq(true)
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
