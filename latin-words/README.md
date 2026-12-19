Latin Words
-------------------------

The corpus is a collection of articles from the "Latinório" blog, on the website www.migalhas.com.br, which contain lists of Latin expressions.

We will extract all Latin words from this corpus, along with their respective frequencies.

Unzip the corpus:

	tar -xzf latin-corpus.tgz

Extract the word list:

	cat latin-corpus/expressoes-latinas*.txt \
	| awk -f ../tools/word-spacer.awk \
	| grep '-' | sed 's/-.*//' \
	| awk '{ for (i=1; i<=NF; i++) word[tolower($i)]++; } END { for (i in word) print i, word[i]; }' \
	| awk -f ../tools/list-lines-whose-first-word-exist-in-a-dict.awk -v DICT=/usr/share/dict/portuguese -v INVERT=1 \
	| awk '{ print $2, $1 }' | sort -h \
	| awk '$2 ~ /^[[:alpha:]]+$/' \
	> latin-words.txt

Note that we filter out words that exist in Portuguese dictionary.

Listing the 100 most frequent words:

	tail -n 100 latin-words.txt

	7 legem
	7 mea
	7 nobis
	7 potius
	7 primum
	7 recte
	7 reus
	7 sibi
	7 suum
	7 tantum
	7 tempus
	7 tibi
	7 uti
	7 verbis
	8 adoptio
	8 aliquid
	8 consuetudo
	8 hoc
	8 licet
	8 nulla
	8 omnes
	8 omnibus
	8 pars
	8 possessionem
	8 sive
	8 tamen
	8 vero
	8 vult
	9 actor
	9 bene
	9 conditio
	9 consensus
	9 debitor
	9 eo
	9 fieri
	9 legis
	9 lex
	9 nomine
	9 persona
	9 quia
	9 tempore
	9 ubi
	10 confessio
	10 cujus
	10 damnum
	10 fit
	10 habet
	10 id
	10 lege
	10 nisi
	10 personam
	10 sui
	11 dare
	11 datur
	11 facit
	11 quibus
	12 dicitur
	13 cautio
	13 omnia
	13 rerum
	14 mater
	14 videtur
	15 quo
	15 rem
	15 res
	17 ejus
	17 semper
	17 sine
	18 etiam
	18 post
	19 actus
	19 juris
	20 quid
	21 nec
	23 aut
	24 ab
	25 nihil
	26 actiones
	27 autem
	27 ut
	28 aliud
	30 debet
	33 quam
	33 sed
	34 quae
	35 sit
	39 potest
	42 sunt
	47 vel
	50 animus
	57 quod
	59 cum
	59 qui
	77 actio
	118 in
	129 latinório
	129 silvio
	154 et
	209 est
	221 non

