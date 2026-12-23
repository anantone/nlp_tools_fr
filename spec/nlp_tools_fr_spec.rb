# frozen_string_literal: true

RSpec.describe NlpToolsFr do
  it 'loads the tools' do
    expect([TokenizerFr, SentencesFr, TextnormFr]).to all(be_a(Module))
  end

  it 'leaves the choice of a phonemizer' do
    expect(defined?(Phonemizer)).to be_nil
  end

  it 'depends on the gems it loads' do
    spec = Gem::Specification.load(File.expand_path('../nlp_tools_fr.gemspec', __dir__))
    expect(spec.runtime_dependencies.map(&:name))
      .to eq(%w[phonemizer phonemizer_ffi sentences_fr textnorm_fr tokenizer_fr])
  end

  it 'gives tokens that can be normalized' do
    tokens = TokenizerFr.tokenize('L’ami est-il là ?').map(&:text)
    expect(tokens).to eq(%w[L’ ami est -il là ?])
    expect(TextnormFr.normalize(tokens.first, lowercase: true)).to eq("l'")
  end
end
