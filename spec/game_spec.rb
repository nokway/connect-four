require_relative '../lib/player'
require_relative '../lib/game'

describe GameClass do
  describe '#gameloop' do
    context 'when red game is won' do
      subject(:game_won) { described_class.new }
      let(:player) { instance_double(PlayerClass) }

      before do
        allow(player).to receive(:input).and_return([0, 0], [2, 1], [0, 1], [2, 2], [0, 2], [2, 3], [0, 3])
      end
      it 'displays won' do
        game_won.play
        expect(game_won).to receive(:puts).with('Red won')
      end
    end
  end
end
