# frozen_string_literal: true

require 'tokenizer_fr'
require 'sentences_fr'
require 'textnorm_fr'
require_relative 'nlp_tools_fr/version'

# The NLP tools for French, loaded together: TokenizerFr, SentencesFr and
# TextnormFr.
# This gem has no code of its own.
#
# The gem installs two phonemizers, phonemizer and phonemizer_ffi, and loads
# neither: both define the Phonemizer module, so only one can be required.
module NlpToolsFr
end
