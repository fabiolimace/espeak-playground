Iteration 2
=====================

Replaced `ChangeIfUnstressed()` with `ChangeNotStressed()` in the definition of `e` phoneme.

Out of 110,509 words in the dictionary, 7,281 were corrected, while 533 began to show errors.

Words containing errors will be verified against other sources, such as Forvo and Wiktionary. They will be corrected in subsequent iterations, as required in each case.

Change in phsource/ph_portugal:

	diff --git a/phsource/ph_portugal b/phsource/ph_portugal
	index 68cb5142..80f20a33 100644
	--- a/phsource/ph_portugal
	+++ b/phsource/ph_portugal
	@@ -26,7 +26,7 @@ endphoneme
	 phoneme e
	   vwl starttype #e endtype #e
	   length 180
	-  ChangeIfUnstressed(y)
	+  ChangeIfNotStressed(y)
	   FMT(vowel/e)
	 endphoneme

