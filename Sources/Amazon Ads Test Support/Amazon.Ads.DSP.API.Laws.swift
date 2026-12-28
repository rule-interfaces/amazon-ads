public import Amazon_Ads_DSP

extension Amazon.Ads.DSP.API {
    public enum Laws {}
}

extension Amazon.Ads.DSP.API.Laws {
    public static func reads(_ call: Amazon.Ads.DSP.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.Ads.DSP.API.router)
    }
}
