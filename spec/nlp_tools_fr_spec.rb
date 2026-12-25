# frozen_string_literal: true

RSpec.describe NlpToolsFr do
  it 'loads the tools' do
    expect([TokenizerFr, SentencesFr, TextnormFr, StemmerFr, LemmatizerFr, TaggerFr, StopwordsFr,
            TermfreqFr, Concordance]).to all(be_a(Module))
  end

  it 'leaves the choice of a phonemizer' do
    expect(defined?(Phonemizer)).to be_nil
  end

  it 'depends on the gems it loads' do
    spec = Gem::Specification.load(File.expand_path('../nlp_tools_fr.gemspec', __dir__))
    expect(spec.runtime_dependencies.map(&:name))
      .to eq(%w[concordance lemmatizer_fr phonemizer phonemizer_ffi sentences_fr stemmer_fr stopwords_fr tagger_fr
                termfreq_fr textnorm_fr tokenizer_fr])
  end

  it 'gives tokens that can be normalized' do
    tokens = TokenizerFr.tokenize('L’ami est-il là ?').map(&:text)
    expect(tokens).to eq(%w[L’ ami est -il là ?])
    expect(TextnormFr.normalize(tokens.first, lowercase: true)).to eq("l'")
  end

  it 'gives tokens that can be stemmed' do
    tokens = TokenizerFr.tokenize('Les chevaux galopaient.').map(&:text)
    expect(StemmerFr.stem(tokens)).to eq(%w[le cheval galop .])
  end

  it 'gives tokens that can be lemmatized' do
    tokens = TokenizerFr.tokenize('Les chevaux galopaient.').map(&:text)
    expect(LemmatizerFr.lemma(tokens)).to eq(%w[le cheval galoper .])
  end

  it 'gives tokens whose gender and number can be read' do
    tokens = TokenizerFr.tokenize('Les belles maisons dorment.').map(&:text)
    readings = tokens.zip(TaggerFr.tag(tokens)).map { |token, tag| LemmatizerFr.lemmas(token, pos: tag).first }
    expect(readings.map { |reading| reading && [reading.gender, reading.number] })
      .to eq([[nil, 'p'], %w[f p], %w[f p], [nil, 'p'], nil])
  end

  it 'gives tokens that can be tagged, and tags that choose the lemma' do
    tokens = TokenizerFr.tokenize('Nous avions des avions.').map(&:text)
    tags = TaggerFr.tag(tokens)
    expect(tags).to eq(%w[PRON VERB DET NOUN PUNCT])
    expect(LemmatizerFr.lemma(tokens, pos: tags)).to eq(%w[nous avoir un avion .])
  end

  it 'gives tokens that can be filtered' do
    tokens = TokenizerFr.tokenize('L’ami est-il sur les chevaux ?').map(&:text)
    expect(StopwordsFr.filter(tokens)).to eq(%w[ami chevaux ?])
  end

  it 'counts the words of a text' do
    words = TermfreqFr.terms('Le chat dort, le chien dort.', stopwords: true)
    expect(TermfreqFr.count(words)).to eq('dort' => 2, 'chat' => 1, 'chien' => 1)
  end

  it 'gives words that can be looked up in their context' do
    text = 'Le chat dort. Un chat voit le chien.'
    word = TermfreqFr.top(TermfreqFr.terms(text, stopwords: true), 1).first.first
    expect(Concordance.find(text, word).map(&:text)).to eq(%w[chat chat])
  end
end
