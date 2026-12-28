# Notice

The four files `unified-api-*.json` in this folder are Amazon's own descriptions of a part of the Amazon Ads API v1, unchanged. Amazon publishes them in the repository [amzn/ads-advanced-tools-docs](https://github.com/amzn/ads-advanced-tools-docs), in the folder `unified-campaign-management-migration-skills`, under the MIT licence of that folder, which stands beside them unchanged as `LICENSE` ("Copyright (c) 2026", with no holder named).

Commit: `d0a0dd97c924712cca6eb3f87a4b2916b7354c7a`, read on 28 December 2026. The files last changed on 27 August 2026.
Folder: https://github.com/amzn/ads-advanced-tools-docs/tree/d0a0dd97c924712cca6eb3f87a4b2916b7354c7a/unified-campaign-management-migration-skills/api-specs

| File | Product | Operations | SHA-256 |
|---|---|---|---|
| `unified-api-sp.json` | Sponsored Products | 19 | `2a88b88d78494245143378dffccb9dd1b6cf790001c9923e359da167b5b185f2` |
| `unified-api-sb.json` | Sponsored Brands | 31 | `8c73124a1b4795a1bf1cf6029fca5ac789ccf9527746f2158ea33383e444cec0` |
| `unified-api-spglobal.json` | Sponsored Products, global | 19 | `b713b8ecae556a73bbe0024d5e55354d34377df17e4d03d70fd2fd60aeaae293` |
| `unified-api-dsp.json` | Amazon DSP | 28 | `511281500afc63a90612ae11f2d045613b7e5c5b622c2f954199d1f972fc967e` |

`enums-unified-api.json` of the same folder is no OpenAPI description and is not here.

The code generated from the files (the folders `Generated` of `Sources` and `Tests`) is a derived work of them. The AGPL and the commercial licence of this package cover what we add. This package is independent of Amazon, which neither makes nor endorses it.

## What the profiles change

Each description has a folder with its `profile.json`, which the generator reads, and its `record.json`, which keeps the names.

- The six calls on commitments of Amazon DSP are marked deprecated, with the date on which Amazon turns them off. The files do not flag them.
- A location index in a reply may lack `indexData`. The file requires it, but its own three example replies do not hold it.
- A call stands at what it acts on: `POST /adsApi/v1/create/campaigns` is `campaigns.create`. The address that is sent is Amazon's.
- The prefixes `SP`, `SB`, `SPGlobal` and `DSP` of the schemas are left out, because each product has a namespace of its own.
- `Amazon-Ads-ClientId` is no argument of a call: the client sends it.
