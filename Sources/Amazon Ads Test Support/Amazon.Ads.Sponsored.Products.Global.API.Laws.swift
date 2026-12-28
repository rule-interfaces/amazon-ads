public import Amazon_Ads_Sponsored_Products_Global

extension Amazon.Ads.Sponsored.Products.Global.API {
    public enum Laws {}
}

extension Amazon.Ads.Sponsored.Products.Global.API.Laws {
    public static func reads(_ call: Amazon.Ads.Sponsored.Products.Global.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.Ads.Sponsored.Products.Global.API.router)
    }
}
