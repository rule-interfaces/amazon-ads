# Notice

The four files `unified-api-*.json` in this folder are Amazon's own descriptions of a part of the Amazon Ads API v1, unchanged. Amazon publishes them in the repository [amzn/ads-advanced-tools-docs](https://github.com/amzn/ads-advanced-tools-docs), in the folder `unified-campaign-management-migration-skills`, under the MIT licence of that folder, which stands beside them unchanged as `LICENSE` ("Copyright (c) 2026", with no holder named).

Folder: https://github.com/amzn/ads-advanced-tools-docs/tree/main/unified-campaign-management-migration-skills/api-specs

The weekly update (`.github/workflows/update.yml`) copies them and the licence again, from the addresses in `source.json`, so the history
of each file says when its copy was made; it stops when the licence changes.

| File | Product |
|---|---|
| `unified-api-sp.json` | Sponsored Products |
| `unified-api-sb.json` | Sponsored Brands |
| `unified-api-spglobal.json` | Sponsored Products, global |
| `unified-api-dsp.json` | Amazon DSP |

`enums-unified-api.json` of the same folder is no OpenAPI description and is not here.

The code generated from the files (the folders `Generated` of `Sources` and `Tests`) is a derived work of them. The AGPL and the commercial licence of this package cover what we add. This package is independent of Amazon, which neither makes nor endorses it.

## What the profiles change

`profile.json` holds what the generator is told about Sponsored Products and `record.json` the names it gave; for `sb`, `spglobal` and `dsp` they are `profile-<name>.json` and `record-<name>.json`.

- The six calls on commitments of Amazon DSP are marked deprecated, with the date on which Amazon turns them off. The files do not flag them.
- A location index in a reply may lack `indexData`. The file requires it, but its own three example replies do not hold it.
- A call stands at what it acts on: `POST /adsApi/v1/create/campaigns` is `campaigns.create`. The address that is sent is Amazon's.
- The prefixes `SP`, `SB`, `SPGlobal` and `DSP` of the schemas are left out, because each product has a namespace of its own.
- `Amazon-Ads-ClientId` is no argument of a call: the client sends it.
