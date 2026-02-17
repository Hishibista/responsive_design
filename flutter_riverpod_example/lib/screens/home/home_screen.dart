import 'package:flutter/material.dart';
import 'package:flutter_riverpod_example/providers/products_provider.dart';
import 'package:flutter_riverpod_example/shared/cart_icon.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// a consumer widget uses a read only river pod provider 
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    //watch for data changes in the products provider
    // and rebuild the widget here
    final allProducts = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Garage Sale Products'),
        actions: const [CartIcon()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.builder(
          itemCount: allProducts.length,
          gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemBuilder:(context, index) {
            return Container(
              padding: const EdgeInsets.all(20),
              color: Colors.blueGrey.withAlpha(20),
              child: Column(children: [
                Image.asset(
                  allProducts[index].image, 
                  width:60, height:80),
                const SizedBox(height: 10), 
                Text(allProducts[index].title),
                const SizedBox(height:10),
                Text('\$${allProducts[index].price}'), 
              ]
              )
            );
          },
        ),
      ),
    );
  }
}