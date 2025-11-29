# Changelog

## 1.0.0 - 2024-11-29

### Added
- **Proxy support**: New `proxyUrl` parameter in `ShopifyConfig.setConfig()`
- Route all Shopify GraphQL requests through a custom backend proxy
- Bypass ISP restrictions by proxying requests
- Automatic header forwarding to proxy:
  - `X-Shopify-Store-Url`: Original Shopify store URL
  - `X-Shopify-API-Version`: API version
  - `X-Shopify-API-Type`: Request type (storefront or admin)
- Full backward compatibility with original `shopify_flutter` package

### Changed
- Based on `shopify_flutter` v2.6.0
- Modified `ShopifyConfig.setConfig()` to accept optional `proxyUrl` parameter
- When `proxyUrl` is provided, all requests route through the proxy
- When `proxyUrl` is null, works exactly like the original package

### Technical Details
- Modified file: `lib/shopify_config.dart`
- Added conditional URL construction based on `proxyUrl` presence
- Added metadata headers for proxy to forward requests correctly
- No breaking changes to existing API

## Credits
Based on [shopify_flutter](https://pub.dev/packages/shopify_flutter) v2.6.0 by [imsujan276](https://github.com/imsujan276)
