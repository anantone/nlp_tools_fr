# frozen_string_literal: true

require 'tokenizer_fr'
require 'sentences_fr'
require 'textnorm_fr'
require 'stemmer_fr'
require 'lemmatizer_fr'
require 'tagger_fr'
require 'stopwords_fr'
require 'termfreq_fr'
require 'concordance'
require_relative 'nlp_tools_fr/version'

# Les outils de TAL pour le français, chargés ensemble : TokenizerFr,
# SentencesFr, TextnormFr, StemmerFr, LemmatizerFr, TaggerFr, StopwordsFr,
# TermfreqFr et Concordance.
# Ce gem ne contient pas de code.
#
# Il installe deux phonémiseurs, phonemizer et phonemizer_ffi, et n'en charge
# aucun : tous deux définissent le module Phonemizer, on ne peut donc en
# charger qu'un seul avec require.
module NlpToolsFr
end
