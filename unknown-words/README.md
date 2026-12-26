Unknown Words
=============================

The corpus is a collection of 64 ebooks.

The adjective "unknown" is used here for words that do not exist in a specific dictionary.

We will extract all unknown words from this corpus, along with their respective frequencies.

	cat PRIVATE/book-collection/*.txt \
	| awk -f ../tools/word-spacer.awk \
	| awk '{ for (i=1; i<=NF; i++) word[tolower($i)]++; } END { for (i in word) print i, word[i]; }' \
	| awk -f ../tools/list-lines-whose-first-word-exist-in-a-dict.awk -v DICT=/usr/share/dict/brazilian -v INVERT=1 \
	| awk -f ../tools/list-lines-whose-first-word-exist-in-a-dict.awk -v DICT=/usr/share/dict/portuguese -v INVERT=1 \
	| awk '{ print $2, $1 }' | sort -h \
	| awk '$2 ~ /^[[:alpha:]]+$/ && length($2) > 1' \
	> unknown-words.txt

Note that we filter out words that exist in Brazilian and Portuguese dictionary.

Listing the words that does not exist in `dictsource/pt_list`:

	awk '$1 > 100' unknown-words.txt | awk -v LIST=$HOME/git/espeak-br/dictsource/pt_list \
	'BEGIN { while (getline < LIST) { if($1 ~ /\?/) $1=$2; if ($1 ~ /[[:punct:]]/) continue; dict[tolower($1)]=1; } } !($2 in dict) { print }'

Listing the French words that does not exist in `dictsource/pt_list`:

	awk '$1 > 100' unknown-words.txt | awk -v LIST=$HOME/git/espeak-br/dictsource/pt_list \
	'BEGIN { while (getline < LIST) { if($1 ~ /\?/) $1=$2; if ($1 ~ /[[:punct:]]/) continue; dict[tolower($1)]=1; } } !($2 in dict) { print }' \
	| awk '{ print $2, $1 }' \
	| awk -v DICT=/usr/share/dict/french -f ../tools/list-lines-whose-first-word-exist-in-a-dict.awk \
	| awk '{ print $2, $1 }

Listing the words that does not exist in `dictsource/pt_list` that are French and English at the same time:

	awk '$1 > 100' unknown-words.txt | awk -v LIST=$HOME/git/espeak-br/dictsource/pt_list \
	'BEGIN { while (getline < LIST) { if($1 ~ /\?/) $1=$2; if ($1 ~ /[[:punct:]]/) continue; dict[tolower($1)]=1; } } !($2 in dict) { print }' \
	| awk '{ print $2, $1 }' \
	| awk -v DICT=/usr/share/dict/french -f ../tools/list-lines-whose-first-word-exist-in-a-dict.awk \
	| awk -v DICT=/usr/share/dict/american-english -f ../tools/list-lines-whose-first-word-exist-in-a-dict.awk \
	| awk '{ print $2, $1 }


