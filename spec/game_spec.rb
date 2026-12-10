require_relative '../lib/player'
require_relative '../lib/game'

describe GameClass do
  describe '#play' do
    context 'when red game is won' do
      subject(:game_won) { described_class.new }

      it 'displays won' do
        game_won.board_manager.place('Red', 1, 2)
        game_won.board_manager.place('Red', 1, 3)
        game_won.board_manager.place('Red', 1, 4)
        game_won.board_manager.place('Red', 1, 5)
        expect(game_won).to receive(:puts).with('Red won')
        game_won.play
      end
    end
  end
end

# TODO: Add handling for if all the positions on the board are filled
# Todo: Förbättra display method
