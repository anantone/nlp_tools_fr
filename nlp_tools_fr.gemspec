# frozen_string_literal: true

require_relative 'lib/nlp_tools_fr/version'

Gem::Specification.new do |spec|
  spec.name          = 'nlp_tools_fr'
  spec.version       = NlpToolsFr::VERSION
  spec.authors       = 'anantone'
  spec.email         = 'self@anantone.me'

  spec.summary       = 'Petits outils de TAL pour le français, installés ensemble'
  spec.description   = 'Installe un tokeniseur, un découpeur de phrases, un normaliseur de texte, un ' \
                       'outil qui donne les radicaux, un lemmatiseur, un étiqueteur grammatical, un filtre de mots ' \
                       'vides, un compteur de mots, un concordancier et deux phonémiseurs pour le français, ' \
                       'chacun étant un petit gem avec sa commande. ' \
                       'Ce gem ne contient pas de code.'
  spec.homepage      = 'https://codeberg.org/anantone/nlp_tools_fr'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.3'
  spec.metadata = {
    'source_code_uri' => 'https://codeberg.org/anantone/nlp_tools_fr',
    'changelog_uri' => 'https://codeberg.org/anantone/nlp_tools_fr/src/branch/main/CHANGELOG.md',
    'bug_tracker_uri' => 'https://codeberg.org/anantone/nlp_tools_fr/issues',
    'rubygems_mfa_required' => 'true'
  }

  spec.files         = Dir['lib/**/*.rb', 'README.md', 'LICENSE', 'CHANGELOG.md', '.yardopts']
  spec.require_paths = ['lib']

  spec.add_dependency 'concordance', '~> 0.1'
  spec.add_dependency 'lemmatizer_fr', '~> 0.2'
  spec.add_dependency 'phonemizer', '~> 1.1'
  spec.add_dependency 'phonemizer_ffi', '~> 1.1'
  spec.add_dependency 'sentences_fr', '~> 0.1'
  spec.add_dependency 'stemmer_fr', '~> 0.1'
  spec.add_dependency 'stopwords_fr', '~> 0.1'
  spec.add_dependency 'tagger_fr', '~> 0.1'
  spec.add_dependency 'termfreq_fr', '~> 0.2'
  spec.add_dependency 'textnorm_fr', '~> 0.1'
  spec.add_dependency 'tokenizer_fr', '~> 0.1'

  spec.add_development_dependency 'kramdown' # YARD markdown provider
  spec.add_development_dependency 'rake'
  spec.add_development_dependency 'rdoc'
  spec.add_development_dependency 'rspec', '~> 3.13'
  spec.add_development_dependency 'rubocop', '~> 1.93'
  spec.add_development_dependency 'yard'
end
