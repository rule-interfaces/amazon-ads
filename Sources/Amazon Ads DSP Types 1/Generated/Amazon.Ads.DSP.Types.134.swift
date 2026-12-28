public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSize: Hashable, Sendable, JSON.Coded {
        public var height: Int32
        public var width: Int32

        public init(height: Int32, width: Int32) {
            self.height = height
            self.width = width
        }
    }
}
