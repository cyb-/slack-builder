# frozen_string_literal: true

RSpec.shared_examples 'collection element' do
  it 'is not converted to the array of its elements' do
    expect(Array(element)).to eq([element])
  end
end
