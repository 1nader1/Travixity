import 'package:flutter/material.dart';

import 'package:travixity/app_data.dart';
import 'package:travixity/widgets/category_items.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  GridView(
        padding: const EdgeInsets.all(15),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 7 / 8,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        children: [
          ...Categories_data.map(
            (categoryData) =>
                CategoryItems(categoryData.id, categoryData.title, categoryData.imageUrl),
          ).toList(),
        ],
    );
  }
}
