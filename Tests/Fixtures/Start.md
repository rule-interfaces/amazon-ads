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
let page = try await ads.campaigns.query(adProductFilter: .init(include: ["SPONSORED_PRODUCTS"]), profile: profile)
```

A call that writes answers for each item apart: `success` and `error` can both hold some, each with the `index` of its item, and nothing is thrown for the ones that failed.

### Calls that can spend money

- `create` and `update` of `campaigns`, `adGroups`, `ads` and `targets`, in each of the four namespaces: they set budgets, bids, and the state in which an ad is shown.
- `create` and `update` of `advertisingDeals`, and `create` of `advertisingDealTargets`, of Sponsored Brands: a deal has a price. That these calls spend money is inferred from that.
- `create` and `update` of `commitments` of Amazon DSP.

### Commitments end

Amazon turns the six calls on commitments of Amazon DSP off in August 2027, and lets no new client use them since October 2026. The compiler warns who uses one: `commitments.list`, `create`, `query`, `retrieve` and `update`, and `commitmentSpends.retrieve`.

### Writing the code again

`swift run --traits Generator "Amazon Ads Generator" generate` writes the code of all four descriptions again.
