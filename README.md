nlp_tools_fr
============

Small NLP tools for French, installed together. This gem has no code of its own: it depends on the tools below, each a gem with its own command, documentation and repository.

| Tool | Command | What it does | Repository |
|---|---|---|---|
| tokenizer_fr | `tokenizer_fr` | Cuts a text into words, numbers and punctuation marks, each with its position; knows elisions (`l’ami`), inversions (`a-t-il`) and abbreviations. | [codeberg.org/anantone/tokenizer_fr](https://codeberg.org/anantone/tokenizer_fr) |
| sentences_fr | `sentences_fr` | Cuts a text into sentences, each with its position and its tokens; keeps `M.`, `p. 3` and `« Viens ! » dit-il` whole. | [codeberg.org/anantone/sentences_fr](https://codeberg.org/anantone/sentences_fr) |
| textnorm_fr | `textnorm_fr` | Normalizes text: Unicode form, spaces, apostrophes, and on request lowercase, accents, punctuation. | [codeberg.org/anantone/textnorm_fr](https://codeberg.org/anantone/textnorm_fr) |
| phonemizer | `phonemize` | Gives the pronunciation in IPA, through the espeak-ng program (voice `fr-fr`). | [codeberg.org/anantone/phonemizer](https://codeberg.org/anantone/phonemizer) |
| phonemizer_ffi | `phonemize_ffi` | The same, through the espeak-ng library: much faster on large batches. | [codeberg.org/anantone/phonemizer_ffi](https://codeberg.org/anantone/phonemizer_ffi) |

Each repository's README has the full rules, options and limits.


Installation
----------------------------------------------------------------

```bash
gem install nlp_tools_fr
```

This installs the five gems and their commands. The phonemizers also need espeak-ng: its program for `phonemize`, its library for `phonemize_ffi`.

```bash
apt install espeak-ng          # Debian/Ubuntu, the program
apt install libespeak-ng-dev   # Debian/Ubuntu, the library
brew install espeak-ng         # macOS, both
```

The two phonemizers give the same output. `phonemize` starts the espeak-ng program once per word, which is fine for a few words; `phonemize_ffi` calls the library directly and is the one for large batches.


Command line
----------------------------------------------------------------

```bash
tokenizer_fr "L’ami est-il là ?"            # one token per line
sentences_fr "Il pleut. Tant pis !"           # one sentence per line
textnorm_fr --lowercase "L’Ami  est là"
phonemize --language fr-fr "les amis"
phonemize_ffi --language fr-fr "les amis"
```

Each command has `--help`.


In Ruby
----------------------------------------------------------------

```ruby
require "nlp_tools_fr"  # loads the tokenizer, the sentence splitter and the normalizer
require "phonemizer"    # or "phonemizer_ffi", for large batches: never both

TokenizerFr.tokenize("L’ami est-il là ?").map(&:text)
# => ["L’", "ami", "est", "-il", "là", "?"]

SentencesFr.split("Il pleut. Tant pis !").map(&:text)
# => ["Il pleut.", "Tant pis !"]

TextnormFr.normalize("L’Ami  est là", lowercase: true)
# => "l'ami est là"

Phonemizer.phonemize("les amis", language: "fr-fr")
# => "lez ami"
```

The two phonemizers have the same `Phonemizer.phonemize`, so the rest of the code does not change with the one you load. Both define the `Phonemizer` module, which is why this gem loads neither and only one can be required in a program.

To keep positions in the original text, tokenize first, then normalize each token. Give the phonemizer whole phrases, not single tokens: the pronunciation of a word can depend on the next one.


Development
----------------------------------------------------------------

```bash
bundle install
bundle exec rake              # specs + rubocop
```

Until the tools are published on RubyGems, the Gemfile reads tokenizer_fr, sentences_fr and textnorm_fr from the folders beside this one.


License
----------------------------------------------------------------

MIT
