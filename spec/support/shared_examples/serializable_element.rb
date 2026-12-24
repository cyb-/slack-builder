# frozen_string_literal: true

RSpec.shared_examples 'serializable element' do
  describe '#to_hash' do
    subject { element.to_hash }

    it { is_expected.to eq(element.to_h) }
  end

  describe '#as_json' do
    subject { element.as_json }

    it { is_expected.to eq(element.to_h) }
  end

  describe '#to_json' do
    subject { element.to_json }

    it { is_expected.to eq(element.to_h.to_json) }

    context 'when called by JSON.generate' do
      subject { JSON.generate(element) }

      it { is_expected.to eq(element.to_h.to_json) }
    end
  end
end
