# frozen_string_literal: true

RSpec.shared_examples 'appendable element' do
  it 'is not converted to the array of its elements' do
    expect(Array(element)).to eq([element])
  end
end
