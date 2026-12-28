public import JSON
public import JSON_Macros

extension Amazon.Ads.Sponsored.Brands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFormatProperties: Hashable, Sendable, JSON.Coded {
        public var height: Int32?
        public var left: Int32?
        public var top: Int32?
        public var width: Int32?

        public init(height: Int32? = nil, left: Int32? = nil, top: Int32? = nil, width: Int32? = nil) {
            self.height = height
            self.left = left
            self.top = top
            self.width = width
        }
    }
}
