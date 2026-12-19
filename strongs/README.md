# Strong's meanings in other languages

The From Gravel Hill Bible app shows the Hebrew or Greek word behind a Strong's-tagged
word in the reader. Its dictionary (Strong's, plus STEPBible's English
glosses) is bundled in the app. When the app's language is German, Spanish,
French or Chinese, it downloads that language's file from this folder the
first time a word is looked up, and shows the meanings in that language.
Until then, and offline, it shows the English meanings.

The app downloads these files from the `main` branch of this repository and
checks each file's size and SHA-256 (`strongs_meanings_manifest.dart` in the
app), so a changed or damaged file is refused and the app keeps showing English.
To publish a new version: rebuild with the scripts in the app repository
(`tool/strongs/build_ubs_meanings.py` and friends, in the Basic Bible repository), commit and push here, then in the app run
`python3 tool/strongs/write_meanings_manifest.py <a checkout of this repo>` and
commit the manifest. (The files were first built by PopGTN for Basic Bible and
copied here so they stay available.)

| File | Language | Content | Licence |
| --- | --- | --- | --- |
| `meanings_es.json.gz` | Spanish | UBS dictionaries: glosses and short definitions | CC BY-SA 4.0 |
| `meanings_fr.json.gz` | French | UBS dictionaries: glosses and short definitions | CC BY-SA 4.0 |
| `meanings_zh.json.gz` | Chinese (simplified) | UBS dictionaries: glosses and short definitions | CC BY-SA 4.0 |
| `meanings_de.json.gz` | German | STEPBible's glosses, machine-translated | CC BY 4.0 |

Each file is gzipped JSON:

- UBS: `{"source": "ubs", "revision": "...", "senses": {"H7225": [["principio", "punto en el tiempo ..."], ...]}}`,
  each sense `[glosses]` or `[glosses, short definition]`, keyed by Strong's
  number (`H1`-`H8674`, `G1`-`G5624`).
- German: `{"source": "stepbible-glosses", "language": "de", "glosses": {"first: beginning": "erster: Anfang", ...}}`,
  STEPBible's English gloss to its German translation.

Rights notes: [`licenses/strongs/`](../licenses/strongs/).

## UBS dictionaries (Spanish, French, Chinese)

Built by `tool/strongs/build_ubs_meanings.py` (app repository) from
<https://github.com/ubsicap/ubs-open-license> (revision b5ec693).

> UBS Dictionary of Biblical Hebrew © United Bible Societies, 2023. Adapted
> from Semantic Dictionary of Biblical Hebrew © 2000-2023 United Bible
> Societies.
>
> UBS Dictionary of New Testament Greek, © United Bible Societies, 2023.
> Adapted from Semantic Dictionary of Biblical Greek: © United Bible Societies
> 2018-2023, which is adapted from Greek-English Lexicon of the New Testament:
> Based on Semantic Domains, Eds. J P Louw, Eugene Albert Nida © United Bible
> Societies 1988, 1989.

Licensed under the [Creative Commons Attribution-ShareAlike 4.0 International
License](https://creativecommons.org/licenses/by-sa/4.0/). These files are
adapted (only the glosses and short definitions, under Strong's numbers,
with the markup removed; the changes are listed in
[`licenses/strongs/ubs-dictionaries.md`](../licenses/strongs/ubs-dictionaries.md))
and are licensed under the same licence.

## German glosses

Built by `tool/strongs/build_translated_glosses.py` (app repository) from
`tool/strongs/stepbible_glosses_de.tsv`: STEPBible's English glosses
(TBESH/TBESG; data created by www.STEPBible.org based on work at Tyndale
House Cambridge) machine-translated into German, with the usual German
spellings of biblical names. Licensed under the [Creative Commons Attribution
4.0 International License](https://creativecommons.org/licenses/by/4.0/),
like STEPBible's data. Corrections are welcome: edit the TSV in the app
repository and rebuild.
