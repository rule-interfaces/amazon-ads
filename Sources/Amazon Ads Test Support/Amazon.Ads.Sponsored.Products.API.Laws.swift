public import Amazon_Ads_Sponsored_Products

extension Amazon.Ads.Sponsored.Products.API {
    public enum Laws {}
}

extension Amazon.Ads.Sponsored.Products.API.Laws {
    public static func reads(_ call: Amazon.Ads.Sponsored.Products.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.Ads.Sponsored.Products.API.router)
    }
}
