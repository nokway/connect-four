require_relative './player'

describe PlayerClass do
  subject(:player_select) { described_class.new }
  describe '#select_current player' do
    context 'when current player for player id 1 ' do
      it 'returns red' do
        player = player_select.select_current_player(player_array)
        expect(player).to eq('Red')
      end
    end
  end

  # next we do switch player
end
