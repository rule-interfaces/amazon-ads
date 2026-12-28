import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.Ads.DSP {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConstituentIndexValue: Hashable, Sendable, JSON.Coded {
        @Named("brandSales")
        public var brandSales: Double
        @Named("categorySales")
        public var categorySales: Double
        @Named("postalCode")
        public var postalCode: String

        public init(brandSales: Double, categorySales: Double, postalCode: String) {
            self.brandSales = brandSales
            self.categorySales = categorySales
            self.postalCode = postalCode
        }
    }
}
