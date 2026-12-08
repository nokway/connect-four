# frozen_string_literal: true

require_relative '../lib/won'
require_relative '../lib/board'

describe WonGame do
  subject(:game_won_row) { described_class.new }
  describe '#won by row' do
    let(:board) { BoardClass.new }
    context 'when second row has 4 red in a row ' do
      it 'returns true' do
        board.place('Red', 0, 4)
        board.place('Red', 1, 4)
        board.place('Red', 2, 4)
        board.place('Red', 3, 4)

        expect(game_won_row.won_row_red?(board.board_array, 4)).to eq(true)
      end
    end

    context 'when there is a down right win for red' do
      it 'returns true ' do
        board.place('Red', 0, 5)
        board.place('Red', 1, 4)
        board.place('Red', 2, 3)
        board.place('Red', 3, 2)

        expect(game_won_row.won_downright?('Red', board.board_array)).to eq true
      end
    end

    context 'when there is a down left win for red' do
      it 'returns true ' do
        board.place('Red', 6, 5)
        board.place('Red', 5, 4)
        board.place('Red', 4, 3)
        board.place('Red', 3, 2)

        expect(game_won_row.won_downleft?('Red', board.board_array)).to eq true
      end
    end
  end
  describe '#won by column' do
    subject(:game_won_column) { described_class.new }
    context 'when four in a row on 0:th column' do
      let(:board) { BoardClass.new }
      it 'returns true ' do
        board.place('Red', 0, 5)
        board.place('Red', 0, 4)
        board.place('Red', 0, 3)
        board.place('Red', 0, 2)

        expect(game_won_column.won_column?('Red', 0, board.board_array)).to eq true
      end
    end
  end
end
