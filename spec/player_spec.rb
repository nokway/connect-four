require_relative '../lib/player'

describe PlayerClass do
  subject(:player_switch) { described_class.new }
  describe '#switch players' do
    context 'when current player blue switch and return red' do
      it 'returns the other player' do
        player_switch.switch_players
        expect(player_switch.current_player).to eq('Blue')
      end
    end
  end
end
