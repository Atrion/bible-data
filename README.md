# bible-data

Data repository for the From Gravel Hill Bible app.

This repo now separates:

- production-ready catalogs that are intended to drive in-app downloads
- testing/research catalogs that are useful for development but should not be
  treated as legally cleared distribution lists
- per-translation license notes extracted from the source files when possible

## Layout

```text
bible-data/
  catalog/
    translations.json
    production/
      bibles.json         (what the app downloads from)
    research/
      pending_review.json
  docs/
    repositories.md       (how repositories work / make your own)
    making-a-hymn-book.md (by hand or with ChatGPT/Claude)
    importing-hymn-books.md
  templates/
    hymn-book-template.json
    ai-hymn-book-prompt.md
  schemas/
    repo-index-v1.schema.json
    hymnal-v1.schema.json
  licenses/
    README.md
    hymnals/              (permission records per hymn book)
    bibles/
      asv.md
      kjv.md
      kjvcpb.md
      web.md
      ebible-public-domain.md
  ebible_list.json        (full eBible.org list: testing only, not cleared)
  bibles/                 (Bible texts; hymn books are never stored here)
    <Language>/<id>/      (one folder per language, one per translation)
      English/kjv/eng-kjv2006_usfx.xml
      German/lut1912/deu1912_usfx.zip
      ...
```

Each translation folder holds the source text (USFX XML, or eBible's USFX
zip) plus eBible's metadata when there is any. The folder name is the
translation's id, which the app also shows as its abbreviation.

## Prebuilt databases (GitHub Releases)

The app downloads Bibles as prebuilt, gzipped SQLite databases so phones
don't have to parse them. They are too big for git (about 60 MB each
unzipped), so they live as assets on a GitHub Release named
`sqlite-v<parser version>`, e.g.
`https://github.com/Atrion/bible-data/releases/download/sqlite-v6/bsb.sqlite.gz`.
Each catalog entry lists that file as a `sqlite_gz` artifact, next to the
source file the web app and older app versions use.

To rebuild them (after the app's parser version changes, or a text is
updated), from the `basic_bible` app repo:

```sh
flutter test tool/bibles/build_catalog_sqlite_test.dart \
    --dart-define=BIBLE_MANIFEST=/path/to/manifest.json --dart-define=FORCE=true
```

then upload the `*.sqlite.gz` files to a new `sqlite-v<N>` release and
update each `sqlite_gz` artifact's URL, `sizeBytes` and `sha256`.


## Safety Rules

- `catalog/production/bibles.json` is the source of truth for content that you
  currently believe you can legally bundle or offer for download.
- `ebible_list.json` is a testing snapshot and must not be
  treated as a cleared production catalog.
- `catalog/research/pending_review.json` is for sources you are investigating.
- If rights are unclear, do not mirror or distribute the content from this repo
  through the app. Prefer metadata-only listing, official-source links, or
  user-import flows until the rights are confirmed.

## Hymnbooks

Hymnbooks need extra care. Permission to include a hymnbook in the app is only
safe if that permission actually covers the included works and your intended
distribution method. A hymnbook can include:

- public-domain songs
- copyrighted songs
- copyrighted arrangements
- copyrighted translations
- compilation or editorial rights

If the permission is only for the book as a compilation, that may still not
clear every song for app distribution. Track rights per hymnbook and, when
needed, per song.

- `catalog/production/hymnals.json` is the **official hymnal repository** the
  app downloads hymn books from. A book is listed only once its rights are
  recorded in `licenses/hymnals/`. (The Believers Hymn Book and The New
  Believers Hymnbook are bundled inside the app instead, by permission of
  John Ritchie Ltd; their records are in `licenses/hymnals/`.)
- [`docs/making-a-hymn-book.md`](docs/making-a-hymn-book.md): make a hymn
  book file by hand or with ChatGPT/Claude (templates in `templates/`).
  [`docs/importing-hymn-books.md`](docs/importing-hymn-books.md): import it
  into the app. The app links to both from its Hymn books screen.
- [`docs/repositories.md`](docs/repositories.md) explains how hymnal
  repositories work and how anyone can publish their own. The app links to
  it from its repository screen. File formats are defined in `schemas/`.
- Full hymn texts are **not** stored in this public repo. The working files in
  `hymnbooks/` are local only and must stay untracked.
- Takedown requests: email contact@joshuamc.ca (private) or the issue
  template in `.github/ISSUE_TEMPLATE/` (public).

## Current Production Catalog

The compatibility catalog remains at:

`catalog/translations.json`

It mirrors the current production Bible catalog so existing app code can keep
working while the repo structure evolves.
