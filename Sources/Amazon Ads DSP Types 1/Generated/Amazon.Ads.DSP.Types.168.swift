import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePixalateFraudInvalidTraffic: Hashable, Sendable, JSON.Coded {
        @Named("excludeAppsAndDomains")
        public var excludeAppsAndDomains: Bool?
        @Named("excludeIpAddressAndUserAgents")
        public var excludeIpAddressAndUserAgents: Bool?
        @Named("excludeOttAndMobileDevices")
        public var excludeOttAndMobileDevices: Bool?
        @Named("excludeRemovedAppsFromAppStores")
        public var excludeRemovedAppsFromAppStores: Bool?

        public init(excludeAppsAndDomains: Bool? = nil, excludeIpAddressAndUserAgents: Bool? = nil, excludeOttAndMobileDevices: Bool? = nil, excludeRemovedAppsFromAppStores: Bool? = nil) {
            self.excludeAppsAndDomains = excludeAppsAndDomains
            self.excludeIpAddressAndUserAgents = excludeIpAddressAndUserAgents
            self.excludeOttAndMobileDevices = excludeOttAndMobileDevices
            self.excludeRemovedAppsFromAppStores = excludeRemovedAppsFromAppStores
        }
    }
}
