public import Amazon_Ads_Sponsored_Brands

extension Amazon.Ads.Sponsored.Brands.API {
    public enum Laws {}
}

extension Amazon.Ads.Sponsored.Brands.API.Laws {
    public static func reads(_ call: Amazon.Ads.Sponsored.Brands.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.Ads.Sponsored.Brands.API.router)
    }
}
