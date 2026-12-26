Iteration 1
==========================

The processing of the dictionary words took about 27 minutes. It will repeat in the next iterations.

Out of 110,509 words in the dictionary, 69 were corrected, while 25 began to show errors.

The words that now show errors are due to an issue in the definition of the phoneme `e`, which will be fixed in the next iteration.

Change in `phsource/ph_portugal` to remove `unstressed` from `&` phoneme definition:

	$ git diff
	diff --git a/phsource/ph_portugal b/phsource/ph_portugal
	index 8c8bed94..68cb5142 100644
	--- a/phsource/ph_portugal
	+++ b/phsource/ph_portugal
	@@ -14,7 +14,6 @@ phoneme &
	   length 180
	   ipa ɐ
	   FMT(vowel/a#_3)
	-  unstressed
	 endphoneme
	 
	 phoneme a

Fixed words:

	$ cat FIXED.1.txt 
	> amadurecimento
	> amebiforme
	> amedalhar
	> amedarense
	> amedrontado
	> amedrontador
	> amedrontamento
	> amedrontar
	> amelaçar
	> amelopia
	> amenidade
	> ameninado
	> ameninar
	> amenizador
	> amenizar
	> amenizável
	> americanada
	> americanice
	> americanite
	> americanização
	> americanizar
	> americanófilo
	> americanófobo
	> amerissar
	> amerujar
	> amesendar
	> amesquinhador
	> amesquinhamento
	> amesquinhar
	> amestratino
	> ametabólico
	> ametalar
	> anedonia
	> anedotário
	> anedotista
	> anedotizar
	> anegralhado
	> anegrejar
	> anegriscado
	> aneladura
	> anemizante
	> anemizar
	> anemográfico
	> anemologia
	> anemológico
	> anemométrico
	> anemoscópico
	> anestesia
	> anestesista
	> cameliforme
	> camelornito
	> camerlengado
	> caneladura
	> flamejamento
	> lamelação
	> mameliforme
	> mamelonado
	> manejador
	> panegirista
	> panejamento
	> planejador
	> planejamento
	> planetarização
	> planetografia
	> planetográfico
	> planetologia
	> planetológico
	> ramerranesco
	> unicameralismo

Broken words:

	$ cat BROKEN.1.txt 
	< amancebamento
	< amarelecer
	< amarelejar
	< amarelidão
	< amolecedor
	< amolecimento
	< amortecedor
	< amortecimento
	< amulherengar
	< anabenodátilo
	< anatematismo
	< anatematização
	< anatematizador
	< anatematizar
	< anatematizável
	< anaterapia
	< anencefalia
	< anepatia
	< anepigrafia
	< anepigráfico
	< contramanifestação
	< famigerador
	< janicefalia
	< manifestação
	< manifestador

The broken words are caused by `ChangeIfUnstressed(y)` in `e` phoneme definition. It should be `ChangeIfNotStressed(y)`. It will be fixed in the next iteration.

