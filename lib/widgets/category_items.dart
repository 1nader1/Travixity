import 'package:flutter/material.dart';
import '../screens/category_trips_sc.dart';

class CategoryItems extends StatelessWidget {
  final String id;
  final String title;
  final String imageUrl;

  CategoryItems(this.id,this.title, this.imageUrl);

  void selectCategory(BuildContext context) {
    Navigator.of(context).pushNamed(
      CategoryTripsSc.routeName,
      arguments: {
        'id': id,
        'title': title,
      },
      
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => selectCategory(context),
      splashColor: Theme.of(context).colorScheme.primary,
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15) ,
            child: Image.network(imageUrl, height: 250, fit: BoxFit.cover),
          ),
      
          Container(
            padding: const EdgeInsets.all(10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color.fromARGB(63, 0, 0, 0),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
        ],
      ),
    );
  }
}
