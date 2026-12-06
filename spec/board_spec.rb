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
  describe '#valid' do
    subject(:board_valid) { described_class.new }
    context 'when a move is placed on an occupied position' do
      it 'returns false' do
        board_valid.place('Red', 2, 3)

        expect(board_valid.valid_move?(2, 3, board_valid.board_array)).to eq false
      end
    end

    context 'when a move is placed on a non-occupied position' do
      it 'returns true' do
        expect(board_valid.valid_move?(3, 3, board_valid.board_array)).to eq true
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
