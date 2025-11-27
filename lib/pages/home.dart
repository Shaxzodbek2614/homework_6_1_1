// lib/pages/home.dart
import 'package:flutter/material.dart';

import '../model/product.dart';
import '../model/product_repostry.dart';
import '../supplemental/asymmetric_view.dart';

class HomePage extends StatelessWidget {
  final Category category;

  const HomePage({
    Key? key,
    required this.category,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AsymmetricView(
      products: ProductsRepository.loadProducts(category),
    );
  }
}
