nlp_tools_fr
============

De petits outils de TAL (traitement automatique des langues) pour le français, installés ensemble. Ce gem ne contient pas de code : il dépend des outils ci-dessous, dont chacun est un gem avec sa commande, sa documentation et son dépôt.

| Outil | Commande | Ce qu'il fait | Dépôt |
|---|---|---|---|
| tokenizer_fr | `tokenizer_fr` | Découpe un texte en mots, nombres et signes de ponctuation, chacun avec sa position ; connaît les élisions (`l’ami`), les inversions (`a-t-il`) et les abréviations. | [codeberg.org/anantone/tokenizer_fr](https://codeberg.org/anantone/tokenizer_fr) |
| sentences_fr | `sentences_fr` | Découpe un texte en phrases, chacune avec sa position et ses tokens ; ne coupe pas `M.`, `p. 3` ni `« Viens ! » dit-il`. | [codeberg.org/anantone/sentences_fr](https://codeberg.org/anantone/sentences_fr) |
| textnorm_fr | `textnorm_fr` | Normalise un texte : forme Unicode, espaces, apostrophes et, sur demande, minuscules, accents, ponctuation. | [codeberg.org/anantone/textnorm_fr](https://codeberg.org/anantone/textnorm_fr) |
| stemmer_fr | `stemmer_fr` | Donne le radical des mots, selon l'algorithme Snowball : `chevaux` donne `cheval`, `chantait` donne `chant`. | [codeberg.org/anantone/stemmer_fr](https://codeberg.org/anantone/stemmer_fr) |
| lemmatizer_fr | `lemmatizer_fr` | Donne le lemme des mots, leur forme de dictionnaire, d'après la base Lexique : `chevaux` donne `cheval`, `chantait` donne `chanter`. Donne aussi, sur demande, leur genre et leur nombre. | [codeberg.org/anantone/lemmatizer_fr](https://codeberg.org/anantone/lemmatizer_fr) |
| tagger_fr | `tagger_fr` | Donne la catégorie grammaticale de chaque mot d'une phrase (nom, verbe, adjectif…), d'après ses voisins : dans « Je porte la porte », un verbe puis un nom. | [codeberg.org/anantone/tagger_fr](https://codeberg.org/anantone/tagger_fr) |
| stopwords_fr | `stopwords_fr` | Retire les mots vides (`le`, `de`, `est`…) : une liste de base tirée de Snowball, une liste étendue sur demande. | [codeberg.org/anantone/stopwords_fr](https://codeberg.org/anantone/stopwords_fr) |
| termfreq_fr | `termfreq_fr` | Compte les mots d'un texte et donne la part de chacun, du plus fréquent au moins fréquent ; sur demande, sans les mots vides ou par radical. Compte aussi les suites de mots (n-grammes) et trouve les paires de mots qui vont ensemble (collocations). | [codeberg.org/anantone/termfreq_fr](https://codeberg.org/anantone/termfreq_fr) |
| concordance | `concordance` | Trouve tous les emplois d'un mot ou d'une expression et montre chacun avec les mots qui l'entourent, ou leur place dans le texte. Convient à toute langue qui sépare les mots par des espaces ; sa documentation est en anglais. | [codeberg.org/anantone/concordance](https://codeberg.org/anantone/concordance) |
| phonemizer | `phonemize` | Donne la prononciation en API (alphabet phonétique international), au moyen du programme espeak-ng (voix `fr-fr`). | [codeberg.org/anantone/phonemizer](https://codeberg.org/anantone/phonemizer) |
| phonemizer_ffi | `phonemize_ffi` | La même chose, au moyen de la bibliothèque espeak-ng : beaucoup plus rapide sur de gros volumes. | [codeberg.org/anantone/phonemizer_ffi](https://codeberg.org/anantone/phonemizer_ffi) |

Le README de chaque dépôt donne toutes les règles, les options et les limites.


Installation
----------------------------------------------------------------

```bash
gem install nlp_tools_fr
```

Cette commande installe les onze gems et leurs commandes. Les phonémiseurs ont aussi besoin d'espeak-ng : du programme pour `phonemize`, de la bibliothèque pour `phonemize_ffi`.

```bash
apt install espeak-ng          # Debian/Ubuntu, le programme
apt install libespeak-ng-dev   # Debian/Ubuntu, la bibliothèque
brew install espeak-ng         # macOS, les deux
```

Les deux phonémiseurs donnent le même résultat. `phonemize` lance le programme espeak-ng une fois par mot, ce qui convient pour quelques mots ; `phonemize_ffi` appelle directement la bibliothèque : c'est lui qu'il faut pour les gros volumes.


Ligne de commande
----------------------------------------------------------------

```bash
tokenizer_fr "L’ami est-il là ?"            # un token par ligne
sentences_fr "Il pleut. Tant pis !"           # une phrase par ligne
textnorm_fr --lowercase "L’Ami  est là"
stemmer_fr chevaux chantait                   # le radical de chaque mot
lemmatizer_fr chevaux chantait                # le lemme de chaque mot
lemmatizer_fr --all belles                    # toutes ses lectures, avec le genre et le nombre
tokenizer_fr "Je porte la porte." | tagger_fr  # chaque mot et sa catégorie
stopwords_fr "le chat est sur la table"      # le texte sans ses mots vides
termfreq_fr --stopwords "Le chat dort, le chien dort."  # chaque mot, son nombre et sa part
termfreq_fr --ngrams 3 --stopwords roman.txt  # les suites de trois mots
termfreq_fr --collocations roman.txt          # les paires de mots qui vont ensemble, avec un score
concordance "tout à coup" roman.txt           # chaque emploi de l'expression, avec son contexte
concordance --plot Emma roman.txt             # la place des emplois dans le texte
phonemize --language fr-fr "les amis"
phonemize_ffi --language fr-fr "les amis"
```

Chaque commande a une option `--help`.


En Ruby
----------------------------------------------------------------

```ruby
require "nlp_tools_fr"  # charge le tokeniseur, le découpeur de phrases, le normaliseur, les radicaux, les lemmes, les catégories, les mots vides, le compteur de mots et le concordancier
require "phonemizer"    # ou "phonemizer_ffi", pour les gros volumes : jamais les deux

TokenizerFr.tokenize("L’ami est-il là ?").map(&:text)
# => ["L’", "ami", "est", "-il", "là", "?"]

SentencesFr.split("Il pleut. Tant pis !").map(&:text)
# => ["Il pleut.", "Tant pis !"]

TextnormFr.normalize("L’Ami  est là", lowercase: true)
# => "l'ami est là"

StemmerFr.stem(%w[chevaux chantait])
# => ["cheval", "chant"]

LemmatizerFr.lemma(%w[chevaux chantait])
# => ["cheval", "chanter"]

lecture = LemmatizerFr.lemmas("belles").first
[lecture.lemma, lecture.gender, lecture.number]
# => ["beau", "f", "p"]

mots = %w[Nous avions des avions .]
TaggerFr.tag(mots)
# => ["PRON", "VERB", "DET", "NOUN", "PUNCT"]

LemmatizerFr.lemma(mots, pos: TaggerFr.tag(mots))  # le lemme choisi d'après la catégorie
# => ["nous", "avoir", "un", "avion", "."]

StopwordsFr.filter(%w[le chat est sur la table])
# => ["chat", "table"]

TermfreqFr.count(TermfreqFr.terms("Le chat dort, le chien dort.", stopwords: true))
# => {"dort"=>2, "chat"=>1, "chien"=>1}

TermfreqFr.ngrams("Il boit une tasse de thé", 3, stopwords: true)
# => ["boit une tasse", "tasse de thé"]

Concordance.find("Le chat dort. Un chat voit le chien.", "chat", width: 7).map { |emploi| [emploi.left, emploi.text, emploi.right] }
# => [["Le ", "chat", " dort. "], ["rt. Un ", "chat", " voit l"]]

Phonemizer.phonemize("les amis", language: "fr-fr")
# => "lez ami"
```

Les deux phonémiseurs ont la même méthode `Phonemizer.phonemize` : le reste du code ne change pas selon celui que l'on charge. Tous deux définissent le module `Phonemizer` ; c'est pourquoi ce gem n'en charge aucun, et un programme ne peut en charger qu'un seul.

Pour garder les positions dans le texte d'origine, découpez d'abord en tokens, puis normalisez chaque token ou prenez son radical. Retirez les mots vides avant de prendre les radicaux : les listes contiennent des mots entiers, pas des radicaux. `TermfreqFr.terms` fait ces étapes dans cet ordre. Le radical et le lemme servent tous deux à réunir les formes d'un mot : le radical est donné par des règles et n'est pas toujours un mot (`chant` pour `chantait`), le lemme vient d'un dictionnaire et en est un (`chanter`). Donnez au phonémiseur des groupes de mots entiers, pas des tokens isolés : la prononciation d'un mot peut dépendre du suivant.


Pour la poésie
----------------------------------------------------------------

Deux autres gems, faits pour les vers français, s'appuient sur phonemizer_ffi. `nlp_tools_fr` ne les installe pas : ils ont leur propre rythme de publication et une autre licence, l'AGPL (version 3 ou ultérieure).

| Outil | Commande | Ce qu'il fait | Dépôt |
|---|---|---|---|
| scansion | `scansion` | Compte les syllabes des vers et les donne en API, avec les groupes rythmiques et les accents ; reconnaît le vers classique et le vers contemporain (e muet, diérèse). | [github.com/anantone/scansion](https://github.com/anantone/scansion) |
| claudel | `claudel` | Mesure la densité sonore d'un poème à partir de scansion : rimes, échos de syllabes, assonances, allitérations et motifs rythmiques. | [github.com/anantone/claudel](https://github.com/anantone/claudel) |

```bash
gem install claudel   # installe aussi scansion
```


Développement
----------------------------------------------------------------

```bash
bundle install
bundle exec rake              # specs + rubocop
```


Licence
----------------------------------------------------------------

MIT pour ce gem. Chaque outil a sa propre licence, donnée dans son dépôt ; lemmatizer_fr contient une table tirée de Lexique, et tagger_fr un modèle tiré du corpus UD French GSD, tous deux sous licence CC BY-SA 4.0.
