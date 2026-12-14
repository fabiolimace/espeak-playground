#!/bin/awk -f

#
# List the lines of an input file whose fiirst word exist in a dictionary.
#
# Usage:
#
#     # list the lines of pt_list (1000-2000) that start with a word that exists in the french dictionary
#     awk 'NR >= 1000 && NR<=2000' dictsource/pt_list | awk -f list-lines-whose-first-word-exist-in-a-dict.awk -v DICT=/usr/share/dict/french
#

BEGIN {
	while (getline w < DICT) words[tolower(w)]=1;
}

$1 in words {
	print
}

