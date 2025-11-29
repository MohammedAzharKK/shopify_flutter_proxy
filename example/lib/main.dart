import 'package:flutter/material.dart';
import 'package:shopify_flutter_proxy/shopify_flutter.dart';

void main() {
  // Initialize Shopify with proxy
  ShopifyConfig.setConfig(
    storefrontAccessToken: 'your-storefront-access-token',
    storeUrl: 'your-store.myshopify.com',
    storefrontApiVersion: '2024-07',
    cachePolicy: CachePolicy.networkOnly,
    language: 'en',
    // 🔥 Proxy URL - routes all requests through your backend
    proxyUrl: 'https://your-backend.com/api/shopify',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopify Flutter Proxy Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Collection>? collections;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadCollections();
  }

  Future<void> loadCollections() async {
    setState(() => isLoading = true);
    
    try {
      final shopifyStore = ShopifyStore.instance;
      final result = await shopifyStore.getAllCollections();
      
      setState(() {
        collections = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopify Proxy Example'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : collections == null
              ? const Center(child: Text('No collections loaded'))
              : ListView.builder(
                  itemCount: collections!.length,
                  itemBuilder: (context, index) {
                    final collection = collections![index];
                    return ListTile(
                      title: Text(collection.title),
                      subtitle: Text(collection.description ?? ''),
                      leading: collection.image?.originalSrc != null
                          ? Image.network(
                              collection.image!.originalSrc,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            )
                          : const Icon(Icons.shopping_bag),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: loadCollections,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
