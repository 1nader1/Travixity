import 'package:flutter/material.dart';
import '../screens/filters_sc.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Widget buildListTile(String title, IconData icon, Function OnTapLink, ) {
    return ListTile(
      leading: Icon(icon,
      size: 35,
      color: Colors.white),
      title: Text(title,
      style: TextStyle(
        fontFamily: 'Lalezar',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),),
      onTap: () {
        OnTapLink();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            padding: EdgeInsets.only(top: 20),
            alignment: Alignment.center,
            color: Theme.of(context).colorScheme.secondary,
            child: Text(
              'Travixity',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
          SizedBox(height: 20),
          buildListTile(
            'Trips',
            Icons.card_travel,
            () {
              Navigator.of(context).pushReplacementNamed('/');
            },
          ),
          buildListTile(
            'Filters',
            Icons.filter_alt,
            () {
              Navigator.of(context).pushReplacementNamed(FiltersSc.routeName);
            },
          ),
        ],
      ),
    );
  }
}
