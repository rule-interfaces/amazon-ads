import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLocationTarget: Hashable, Sendable, JSON.Coded {
        @Named("locationId")
        public var locationId: String

        public init(locationId: String) {
            self.locationId = locationId
        }
    }
}
