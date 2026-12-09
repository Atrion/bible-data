# American Standard Version (`asv`)

## Source Files Reviewed

- `bibles/English/asv/eng-asv_usfx/eng-asvmetadata.xml` and `copr.htm` (eBible.org
  `eng-asv` edition, the source of `bibles/English/asv/eng-asv_usfx.xml`)
- `bibles/English/asv/asv_osis.xml` (older OSIS copy, kept as a fallback artifact)

## Rights Summary

- The eBible.org metadata states: "The American Standard Version of the Holy
  Bible is in the Public Domain. Copy freely."
- The older OSIS header contains:
  `<rights>We believe that this Bible is found in the Public Domain</rights>`

## Repository Decision

- `rightsStatus`: `public_domain`
- `allowDownload`: `true`
- `allowBundling`: `true`

## Notes

The app bundles ASV as a prebuilt database built from `eng-asv_usfx.xml`.
