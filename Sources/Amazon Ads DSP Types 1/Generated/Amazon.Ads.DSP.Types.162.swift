import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDoubleVerifyAuthenticAttention: Hashable, Sendable, JSON.Coded {
        @Named("universalAttention")
        public var universalAttention: Bool

        public init(universalAttention: Bool) {
            self.universalAttention = universalAttention
        }
    }
}
