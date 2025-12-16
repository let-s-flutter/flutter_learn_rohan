import 'package:flutter/material.dart';
import 'responsive_builder.dart';
import 'product_grid.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: _buildScaffold('Order Food'),
      tablet: _buildScaffold('Order Platform'),
      desktop: _buildScaffold('Order Platform', showAppBar: false),
    );
  }

  Widget _buildScaffold(String title, {bool showAppBar = true}) {
    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(title)) : null,
      body: const ProductGrid(),
      floatingActionButton: !showAppBar
          ? FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.shopping_cart),
            )
          : null,
      bottomNavigationBar: showAppBar
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('View Cart'),
              ),
            )
          : null,
    );
  }
}
