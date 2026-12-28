# amazon-ads

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

The open part of the Amazon Ads API as Swift contracts and types: campaigns for Sponsored Products, Sponsored Brands and Amazon DSP. Independent of Amazon.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-ads", branch: "main")`
- `.product(name: "Amazon Ads", package: "amazon-ads")`
- `.product(name: "Amazon Ads DSP", package: "amazon-ads")`
- `.product(name: "Amazon Ads Sponsored Brands", package: "amazon-ads")`
- `.product(name: "Amazon Ads Sponsored Products", package: "amazon-ads")`
- `.product(name: "Amazon Ads Sponsored Products Global", package: "amazon-ads")`
- `.product(name: "Amazon Ads HTTP Client", package: "amazon-ads")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Ads Test Support", package: "amazon-ads")`

## Products

- `Amazon Ads` (library)
- `Amazon Ads DSP` (library)
- `Amazon Ads Sponsored Brands` (library)
- `Amazon Ads Sponsored Products` (library)
- `Amazon Ads Sponsored Products Global` (library)
- `Amazon Ads HTTP Client` (library)
- `Amazon Ads Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AmazonAdsDSPContracts.API.AdAssociations`

- `create(_:_:)`: `POST /adsApi/v1/create/adAssociations`
- `delete(_:_:)`: `POST /adsApi/v1/delete/adAssociations`
- `query(_:_:)`: `POST /adsApi/v1/query/adAssociations`
- `update(_:_:)`: `POST /adsApi/v1/update/adAssociations`

### `AmazonAdsDSPContracts.API.AdGroups`

- `create(_:_:)`: `POST /adsApi/v1/create/adGroups`
- `query(_:_:)`: `POST /adsApi/v1/query/adGroups`
- `update(_:_:)`: `POST /adsApi/v1/update/adGroups`

### `AmazonAdsDSPContracts.API.Ads`

- `create(_:_:)`: `POST /adsApi/v1/create/ads`
- `query(_:_:)`: `POST /adsApi/v1/query/ads`
- `update(_:_:)`: `POST /adsApi/v1/update/ads`

### `AmazonAdsDSPContracts.API.CampaignForecasts`

- `retrieve(_:_:)`: `POST /adsApi/v1/retrieve/campaignForecasts/dsp`

### `AmazonAdsDSPContracts.API.Campaigns`

- `create(_:_:)`: `POST /adsApi/v1/create/campaigns`
- `query(_:_:)`: `POST /adsApi/v1/query/campaigns`
- `update(_:_:)`: `POST /adsApi/v1/update/campaigns`

### `AmazonAdsDSPContracts.API.CommitmentSpends`

- `retrieve(_:)`: `POST /adsApi/v1/retrieve/commitmentSpends/dsp`

### `AmazonAdsDSPContracts.API.Commitments`

- `list(_:)`: `GET /adsApi/v1/commitments/dsp`
- `create(_:)`: `POST /adsApi/v1/create/commitments/dsp`
- `query(_:)`: `POST /adsApi/v1/query/commitments/dsp`
- `retrieve(_:)`: `POST /adsApi/v1/retrieve/commitments/dsp`
- `update(_:)`: `POST /adsApi/v1/update/commitments/dsp`

### `AmazonAdsDSPContracts.API.GeoLocations`

- `create(_:_:)`: `POST /adsApi/v1/create/geoLocations`

### `AmazonAdsDSPContracts.API.LocationIndexes`

- `create(_:_:)`: `POST /adsApi/v1/create/locationIndexes`
- `list(_:_:)`: `GET /adsApi/v1/locationIndexes`
- `retrieve(_:_:)`: `POST /adsApi/v1/retrieve/locationIndexes`
- `update(_:_:)`: `POST /adsApi/v1/update/locationIndexes`

### `AmazonAdsDSPContracts.API.Targets`

- `create(_:_:)`: `POST /adsApi/v1/create/targets`
- `delete(_:_:)`: `POST /adsApi/v1/delete/targets`
- `query(_:_:)`: `POST /adsApi/v1/query/targets`

### `AmazonAdsSponsoredBrandsContracts.API.AdExtensions`

- `create(_:_:)`: `POST /adsApi/v1/create/adExtensions`
- `query(_:_:)`: `POST /adsApi/v1/query/adExtensions`
- `update(_:_:)`: `POST /adsApi/v1/update/adExtensions`

### `AmazonAdsSponsoredBrandsContracts.API.AdGroups`

- `create(_:_:)`: `POST /adsApi/v1/create/adGroups`
- `delete(_:_:)`: `POST /adsApi/v1/delete/adGroups`
- `query(_:_:)`: `POST /adsApi/v1/query/adGroups`
- `update(_:_:)`: `POST /adsApi/v1/update/adGroups`

### `AmazonAdsSponsoredBrandsContracts.API.Ads`

- `create(_:_:)`: `POST /adsApi/v1/create/ads`
- `delete(_:_:)`: `POST /adsApi/v1/delete/ads`
- `query(_:_:)`: `POST /adsApi/v1/query/ads`
- `update(_:_:)`: `POST /adsApi/v1/update/ads`

### `AmazonAdsSponsoredBrandsContracts.API.AdvertisingDealTargets`

- `create(_:_:)`: `POST /adsApi/v1/create/advertisingDealTargets/sb`
- `delete(_:_:)`: `POST /adsApi/v1/delete/advertisingDealTargets/sb`
- `query(_:_:)`: `POST /adsApi/v1/query/advertisingDealTargets/sb`

### `AmazonAdsSponsoredBrandsContracts.API.AdvertisingDeals`

- `create(_:_:)`: `POST /adsApi/v1/create/advertisingDeals/sb`
- `delete(_:_:)`: `POST /adsApi/v1/delete/advertisingDeals/sb`
- `query(_:_:)`: `POST /adsApi/v1/query/advertisingDeals/sb`
- `update(_:_:)`: `POST /adsApi/v1/update/advertisingDeals/sb`

### `AmazonAdsSponsoredBrandsContracts.API.BrandedKeywordsPricings`

- `create(_:_:)`: `POST /adsApi/v1/create/brandedKeywordsPricings/sb`

### `AmazonAdsSponsoredBrandsContracts.API.Campaigns`

- `create(_:_:)`: `POST /adsApi/v1/create/campaigns`
- `delete(_:_:)`: `POST /adsApi/v1/delete/campaigns`
- `query(_:_:)`: `POST /adsApi/v1/query/campaigns`
- `update(_:_:)`: `POST /adsApi/v1/update/campaigns`

### `AmazonAdsSponsoredBrandsContracts.API.KeywordReservationValidations`

- `create(_:_:)`: `POST /adsApi/v1/create/keywordReservationValidations/sb`

### `AmazonAdsSponsoredBrandsContracts.API.RecommendationTypes`

- `query(_:_:)`: `POST /adsApi/v1/query/recommendationTypes/sb`

### `AmazonAdsSponsoredBrandsContracts.API.Recommendations`

- `create(_:_:)`: `POST /adsApi/v1/create/recommendations/sb`

### `AmazonAdsSponsoredBrandsContracts.API.ReservedTargetPricings`

- `create(_:_:)`: `POST /adsApi/v1/create/reservedTargetPricings/sb`

### `AmazonAdsSponsoredBrandsContracts.API.Targets`

- `create(_:_:)`: `POST /adsApi/v1/create/targets`
- `delete(_:_:)`: `POST /adsApi/v1/delete/targets`
- `query(_:_:)`: `POST /adsApi/v1/query/targets`
- `update(_:_:)`: `POST /adsApi/v1/update/targets`

### `AmazonAdsSponsoredProductsContracts.API.AdExtensions`

- `create(_:_:)`: `POST /adsApi/v1/create/adExtensions`
- `query(_:_:)`: `POST /adsApi/v1/query/adExtensions`
- `update(_:_:)`: `POST /adsApi/v1/update/adExtensions`

### `AmazonAdsSponsoredProductsContracts.API.AdGroups`

- `create(_:_:)`: `POST /adsApi/v1/create/adGroups`
- `delete(_:_:)`: `POST /adsApi/v1/delete/adGroups`
- `query(_:_:)`: `POST /adsApi/v1/query/adGroups`
- `update(_:_:)`: `POST /adsApi/v1/update/adGroups`

### `AmazonAdsSponsoredProductsContracts.API.Ads`

- `create(_:_:)`: `POST /adsApi/v1/create/ads`
- `delete(_:_:)`: `POST /adsApi/v1/delete/ads`
- `query(_:_:)`: `POST /adsApi/v1/query/ads`
- `update(_:_:)`: `POST /adsApi/v1/update/ads`

### `AmazonAdsSponsoredProductsContracts.API.Campaigns`

- `create(_:_:)`: `POST /adsApi/v1/create/campaigns`
- `delete(_:_:)`: `POST /adsApi/v1/delete/campaigns`
- `query(_:_:)`: `POST /adsApi/v1/query/campaigns`
- `update(_:_:)`: `POST /adsApi/v1/update/campaigns`

### `AmazonAdsSponsoredProductsContracts.API.Targets`

- `create(_:_:)`: `POST /adsApi/v1/create/targets`
- `delete(_:_:)`: `POST /adsApi/v1/delete/targets`
- `query(_:_:)`: `POST /adsApi/v1/query/targets`
- `update(_:_:)`: `POST /adsApi/v1/update/targets`

### `AmazonAdsSponsoredProductsGlobalContracts.API.AdExtensions`

- `create(_:_:)`: `POST /adsApi/v1/create/adExtensions`
- `query(_:_:)`: `POST /adsApi/v1/query/adExtensions`
- `update(_:_:)`: `POST /adsApi/v1/update/adExtensions`

### `AmazonAdsSponsoredProductsGlobalContracts.API.AdGroups`

- `create(_:_:)`: `POST /adsApi/v1/create/adGroups`
- `delete(_:_:)`: `POST /adsApi/v1/delete/adGroups`
- `query(_:_:)`: `POST /adsApi/v1/query/adGroups`
- `update(_:_:)`: `POST /adsApi/v1/update/adGroups`

### `AmazonAdsSponsoredProductsGlobalContracts.API.Ads`

- `create(_:_:)`: `POST /adsApi/v1/create/ads`
- `delete(_:_:)`: `POST /adsApi/v1/delete/ads`
- `query(_:_:)`: `POST /adsApi/v1/query/ads`
- `update(_:_:)`: `POST /adsApi/v1/update/ads`

### `AmazonAdsSponsoredProductsGlobalContracts.API.Campaigns`

- `create(_:_:)`: `POST /adsApi/v1/create/campaigns`
- `delete(_:_:)`: `POST /adsApi/v1/delete/campaigns`
- `query(_:_:)`: `POST /adsApi/v1/query/campaigns`
- `update(_:_:)`: `POST /adsApi/v1/update/campaigns`

### `AmazonAdsSponsoredProductsGlobalContracts.API.Targets`

- `create(_:_:)`: `POST /adsApi/v1/create/targets`
- `delete(_:_:)`: `POST /adsApi/v1/delete/targets`
- `query(_:_:)`: `POST /adsApi/v1/query/targets`
- `update(_:_:)`: `POST /adsApi/v1/update/targets`

## Laws

- `Amazon.Ads.DSP.API.Laws.reads(_:)`
- `Amazon.Ads.Sponsored.Brands.API.Laws.reads(_:)`
- `Amazon.Ads.Sponsored.Products.API.Laws.reads(_:)`
- `Amazon.Ads.Sponsored.Products.Global.API.Laws.reads(_:)`

## Left out

- The rest of the Amazon Ads API: its descriptions have no open licence.
- Waiting and trying again. A call over Amazon's rate throws `Failure.throttled` with the time to wait; Amazon publishes no numbers for its limits.
- Joining the pages of a query: ask for the next with the `nextToken` of the page before.
- Setting a field to empty: a value left out is not sent, so an update cannot take away an end date or a portfolio, which Amazon does with a null.
- The consent page on which an advertiser gives a program access. `Amazon.Login` takes the code that it gives back.

## Notice

The package is written from four descriptions that Amazon publishes under the MIT licence in [amzn/ads-advanced-tools-docs](https://github.com/amzn/ads-advanced-tools-docs), at commit `d0a0dd97c924712cca6eb3f87a4b2916b7354c7a`. They last changed on 27 August 2026 and are older than Amazon's live service. `Tests/Fixtures` holds them unchanged, with their licence and `NOTICE.md`. The package is independent of Amazon.

Amazon must approve an application for the Ads API before its calls are answered.

### One namespace for each product

| Import | Namespace | Calls |
|---|---|---|
| `Amazon_Ads_Sponsored_Products` | `Amazon.Ads.Sponsored.Products` | 19 |
| `Amazon_Ads_Sponsored_Brands` | `Amazon.Ads.Sponsored.Brands` | 31 |
| `Amazon_Ads_Sponsored_Products_Global` | `Amazon.Ads.Sponsored.Products.Global` | 19 |
| `Amazon_Ads_DSP` | `Amazon.Ads.DSP` | 28 |

The products share addresses, and Amazon describes what such an address takes for each product apart. So each namespace has its own calls and types: a campaign for Sponsored Products is made with `Amazon.Ads.Sponsored.Products`, never with the others.

### Signing in

The token comes from [amazon-login](https://github.com/rule-interfaces/amazon-login), whose region decides the host of Amazon Ads as well: North America, Europe or the Far East. The client sends the token and `Amazon-Ads-ClientId` with every call. The profile, the account and the manager account are arguments of the calls that take them.

```swift
let client = try Amazon.Ads.client(signedInBy: login, refreshing: refresh, over: network)
let ads = Amazon.Ads.Sponsored.Products.Path(Amazon.Ads.Sponsored.Products.API(over: client))
let page = try await ads.campaigns.query(.init(profile: profile), .init(adProductFilter: .init(include: ["SPONSORED_PRODUCTS"])))
```

A call that writes answers for each item apart: `success` and `error` can both hold some, each with the `index` of its item, and nothing is thrown for the ones that failed.

### Calls that can spend money

- `create` and `update` of `campaigns`, `adGroups`, `ads` and `targets`, in each of the four namespaces: they set budgets, bids, and the state in which an ad is shown.
- `create` and `update` of `advertisingDeals`, and `create` of `advertisingDealTargets`, of Sponsored Brands: a deal has a price. That these calls spend money is inferred from that.
- `create` and `update` of `commitments` of Amazon DSP.

### Commitments end

Amazon turns the six calls on commitments of Amazon DSP off in August 2027, and lets no new client use them since October 2026. The compiler warns who uses one: `commitments.list`, `create`, `query`, `retrieve` and `update`, and `commitmentSpends.retrieve`.

### Writing the code again

`swift run --traits Generator "Amazon Ads Generator" generate --description Tests/Fixtures/unified-api-sp.json --profile Tests/Fixtures/sp/profile.json --record Tests/Fixtures/sp/record.json` writes the code of one description, and so for `sb`, `spglobal` and `dsp`.
