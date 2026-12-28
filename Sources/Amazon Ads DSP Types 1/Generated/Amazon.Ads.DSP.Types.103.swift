import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectIndexValue: Hashable, Sendable, JSON.Coded {
        @Named("indexValue")
        public var indexValue: Double
        @Named("postalCode")
        public var postalCode: String

        public init(indexValue: Double, postalCode: String) {
            self.indexValue = indexValue
            self.postalCode = postalCode
        }
    }
}
