#if HTTPClient
    public import Amazon_Ads
    public import Amazon_Login
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_6749
    public import IETF_RFC_9110
    public import OAuth

    extension Amazon.Ads {
        public static var identifier: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Amazon-Ads-ClientId") }

        public static func client<Store: OAuth.Store.`Protocol`>(
            signedInBy login: Amazon.Login,
            in store: Store,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Self.client(for: login, over: client).authorized(by: login.credential(in: store))
        }

        public static func client(
            signedInBy login: Amazon.Login,
            refreshing refresh: OAuth.Hidden<IETF.RFC.`6749`.Token.Refresh>,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Self.client(for: login, over: client).authorized(by: login.credential(refreshing: refresh))
        }

        static func client(for login: Amazon.Login, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let field = IETF.RFC.`9110`.Field(name: Self.identifier, value: try .init(login.client.identifier.description))
            return client.origin(login.region.advertising).header(field)
        }
    }
#endif
