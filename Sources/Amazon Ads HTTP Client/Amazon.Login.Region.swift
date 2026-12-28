#if HTTPClient
    public import Amazon_Login
    public import IETF_RFC_3986

    extension Amazon.Login.Region {
        public var advertising: IETF.RFC.`3986`.URI {
            switch self {
            case .america: IETF.RFC.`3986`.URI(unchecked: "https://advertising-api.amazon.com")
            case .europe: IETF.RFC.`3986`.URI(unchecked: "https://advertising-api-eu.amazon.com")
            case .east: IETF.RFC.`3986`.URI(unchecked: "https://advertising-api-fe.amazon.com")
            }
        }
    }
#endif
