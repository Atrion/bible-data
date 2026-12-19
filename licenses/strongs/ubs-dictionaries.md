# UBS dictionaries (strongs/meanings_es, _fr, _zh)

- **Source:** United Bible Societies, <https://github.com/ubsicap/ubs-open-license>
  (`dictionaries/hebrew`, `dictionaries/greek`, JSON editions), revision
  b5ec693 (2 December 2026).
- **Licence:** Creative Commons Attribution-ShareAlike 4.0 International,
  <https://creativecommons.org/licenses/by-sa/4.0/>, as stated in the
  repository's `LICENSE.md` and each dictionary's README.
- **Attribution (as UBS asks):**
  - UBS Dictionary of Biblical Hebrew © United Bible Societies, 2023. Adapted
    from Semantic Dictionary of Biblical Hebrew © 2000-2023 United Bible
    Societies.
  - UBS Dictionary of New Testament Greek, © United Bible Societies, 2023.
    Adapted from Semantic Dictionary of Biblical Greek: © United Bible
    Societies 2018-2023, which is adapted from Greek-English Lexicon of the
    New Testament: Based on Semantic Domains, Eds. J P Louw, Eugene Albert
    Nida © United Bible Societies 1988, 1989.
- **Where the app credits it:** the Strong's sheet's sources line and
  "Dictionary sources" sheet (in Spanish, French and Chinese), and the app's
  open-source licenses page.
- **Changes made** (`tool/strongs/build_ubs_meanings.py` in the app):
  - Only the glosses and the short definition of each meaning are kept, for
    the Spanish, French and simplified Chinese editions, listed under the
    Strong's numbers each entry gives. UBS's Aramaic "A" numbers are listed
    under the same Strong's Hebrew number. Comments, Scripture references,
    domains, footnotes and other fields are left out.
  - Links to other entries are replaced by the word they link; footnote,
    reference, domain and source markers, the "=" before Hebrew definitions
    and the "◄ ►" markers are removed; "a > b" (a meaning extended from
    another) is written "a → b"; a few pieces of broken markup are repaired
    or removed; whitespace is tidied.
- **ShareAlike:** the adapted files are licensed under CC BY-SA 4.0 too.
- **Status:** cleared for download by the app.
