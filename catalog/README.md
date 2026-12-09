# Catalog README

This folder contains machine-readable catalogs for the From Gravel Hill Bible app.

## Catalog Types

- `production/bibles.json`
  Cleared or provisionally-cleared Bible download catalog for the app.
- `../ebible_list.json`
  Testing snapshot from eBible.org (the app's last-resort fallback list). Useful for parser and UI work, but not a
  production distribution list.
- `research/pending_review.json`
  A holding area for translations or hymnbooks that still need rights review.
- `translations.json`
  Backward-compatible alias of the production Bible catalog.
- `production/hymnals.json`
  The official hymnal repository index (`"format": "basic-bible-repo"`).
  Format and how to publish other repositories: `../docs/repositories.md`;
  schema: `../schemas/repo-index-v1.schema.json`.

## Rights Fields

Production entries may include these extra rights fields in addition to the app
download metadata:

- `rightsStatus`
  One of:
  - `public_domain`
  - `open_license`
  - `permission_granted`
  - `unclear`
  - `copyrighted_no_distribution`
- `allowDownload`
  Whether the app may offer direct downloads from this repo.
- `allowBundling`
  Whether the app may package the content directly.
- `license`
  Short human-readable license label.
- `licenseUrl`
  URL for the license or source notice.
- `copyrightNotice`
  Plain-text copyright or public-domain note.
- `officialSourceUrl`
  Upstream source or project page.
- `licenseNotesPath`
  Path in this repo to the detailed review notes.

## Language names

- `languageName`: the language's English name. The app groups and filters
  translations by it, so every translation in one language must use the same
  value.
- `nativeLanguageName`: the language's name in that language (`Deutsch`).
- `languageNames`: the language's name in each app language, keyed by
  locale code (`en`, `de`, `es`, `fr`, `zh`).

The app's language picker shows `nativeLanguageName (languageNames[app
language])`, e.g. `Deutsch (German)`, or one name when both match.

## Artifact formats

`sqlite_gz` is a gzipped prebuilt database hosted on a GitHub Release (see the
main README). App versions that predate it ignore it and use the next
artifact, usually `usfx`. `source` records where a text came from
(`{"provider": "eBible.org", "id": "<eBible id>"}`).

Unknown JSON fields are intentionally allowed so the app can safely ignore
rights metadata it does not use yet.
