# shopify_flutter_proxy

A modified version of [shopify_flutter](https://pub.dev/packages/shopify_flutter) with **proxy support** to bypass ISP restrictions and route all Shopify GraphQL requests through a custom backend proxy.

## Features

✅ All features from the original `shopify_flutter` package  
✅ **NEW:** Proxy support via `proxyUrl` parameter  
✅ Bypass ISP restrictions (e.g., Qatar, UAE)  
✅ Route requests through your own backend  
✅ Easy toggle between direct and proxy connections  
✅ Maintains full compatibility with existing code  

## Why Use This Package?

Some ISPs block direct connections to Shopify APIs. This package allows you to:
- Route all GraphQL requests through your backend proxy
- Your backend forwards requests to Shopify
- Completely transparent to your Flutter app code
- No changes needed to existing Shopify API calls

## Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  shopify_flutter_proxy: ^1.0.0
```

Or use the original package name as an override:

```yaml
dependencies:
  shopify_flutter: ^2.6.0

dependency_overrides:
  shopify_flutter:
    git:
      url: https://github.com/yourusername/shopify_flutter_proxy.git
      ref: main
```

## Usage

### Basic Setup (Direct Connection)

```dart
import 'package:shopify_flutter_proxy/shopify_flutter.dart';

void main() {
  ShopifyConfig.setConfig(
    storefrontAccessToken: 'your-storefront-token',
    storeUrl: 'your-store.myshopify.com',
    storefrontApiVersion: '2024-07',
    cachePolicy: CachePolicy.networkOnly,
    language: 'en',
  );
  
  runApp(MyApp());
}
```

### With Proxy (NEW!)

```dart
import 'package:shopify_flutter_proxy/shopify_flutter.dart';

void main() {
  ShopifyConfig.setConfig(
    storefrontAccessToken: 'your-storefront-token',
    storeUrl: 'your-store.myshopify.com',
    storefrontApiVersion: '2024-07',
    cachePolicy: CachePolicy.networkOnly,
    language: 'en',
    proxyUrl: 'https://your-backend.com/api/shopify', // 🔥 NEW!
  );
  
  runApp(MyApp());
}
```

## Backend Proxy Requirements

Your proxy endpoint receives these headers with every GraphQL request:

```
X-Shopify-Storefront-Access-Token: your-token
X-Shopify-Store-Url: https://your-store.myshopify.com
X-Shopify-API-Version: 2024-07
X-Shopify-API-Type: storefront (or admin)
Accept-Language: en
Content-Type: application/json
```

### Example Backend (Node.js/Express)

```javascript
app.post('/api/shopify', async (req, res) => {
  const storeUrl = req.headers['x-shopify-store-url'];
  const apiVersion = req.headers['x-shopify-api-version'];
  const apiType = req.headers['x-shopify-api-type'];
  const token = req.headers['x-shopify-storefront-access-token'] 
             || req.headers['x-shopify-access-token'];
  
  // Build Shopify URL
  const shopifyUrl = apiType === 'admin'
    ? `${storeUrl}/admin/api/${apiVersion}/graphql.json`
    : `${storeUrl}/api/${apiVersion}/graphql.json`;
  
  // Forward request to Shopify
  const response = await fetch(shopifyUrl, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      [apiType === 'admin' ? 'X-Shopify-Access-Token' : 'X-Shopify-Storefront-Access-Token']: token,
      'Accept-Language': req.headers['accept-language']
    },
    body: JSON.stringify(req.body)
  });
  
  // Return Shopify response
  res.json(await response.json());
});
```

## API Usage

All existing `shopify_flutter` APIs work identically:

```dart
// Get products
final shopifyStore = ShopifyStore.instance;
final products = await shopifyStore.getProductsByIds(['product-id']);

// Get collections
final collections = await shopifyStore.getAllCollections();

// Search products
final searchResults = await shopifyStore.searchProducts('query');

// Cart operations
final checkout = await shopifyStore.createCheckout();
```

## Configuration Options

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `storefrontAccessToken` | String | Yes | Your Shopify Storefront API token |
| `storeUrl` | String | Yes | Your Shopify store URL |
| `storefrontApiVersion` | String | No | API version (default: "2024-07") |
| `adminAccessToken` | String | No | Admin API token (for admin operations) |
| `cachePolicy` | CachePolicy | No | GraphQL cache policy |
| `language` | String | No | Language code (default: "en") |
| `proxyUrl` | String | No | **NEW!** Your backend proxy URL |

## Differences from Original Package

The only difference is the addition of the `proxyUrl` parameter in `ShopifyConfig.setConfig()`. When provided:
- All GraphQL requests route through your proxy
- Original store URL and metadata are sent as headers
- Your backend forwards requests to Shopify
- Everything else works identically

## Migration from shopify_flutter

1. Replace `shopify_flutter` with `shopify_flutter_proxy` in `pubspec.yaml`
2. Run `flutter pub get`
3. Add `proxyUrl` parameter to your `ShopifyConfig.setConfig()` call
4. Set up your backend proxy
5. Done! No other code changes needed.

## Credits

This package is based on [shopify_flutter](https://pub.dev/packages/shopify_flutter) by [imsujan276](https://github.com/imsujan276).

## License

MIT License - Same as the original shopify_flutter package

## Support

- 📧 Issues: [GitHub Issues](https://github.com/yourusername/shopify_flutter_proxy/issues)
- 💬 Discussions: [GitHub Discussions](https://github.com/yourusername/shopify_flutter_proxy/discussions)
- 📖 Original Package: [shopify_flutter](https://pub.dev/packages/shopify_flutter)
