import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'categories_screen.dart';
import 'favorites_sc.dart';
import '../models/trip.dart';

class TapsSc extends StatefulWidget {
  final List<Trip> favorieteTrips;

  TapsSc(this.favorieteTrips);

  @override
  State<TapsSc> createState() => _TapsScState();
}

class _TapsScState extends State<TapsSc> {
  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  int _selectedPageIndex = 0;

  late List<Map<String, Object>> _pages;

  @override
  void initState() {
    _pages= [
    {'page': CategoriesScreen(), 'title': 'Categories'},
    {'page': FavoritesSc(widget.favorieteTrips), 'title': 'Favorites'},
  ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pages[_selectedPageIndex]['title'] as String),
        titleTextStyle: Theme.of(context).textTheme.headlineLarge,
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      drawer: AppDrawer(),
      body: _pages[_selectedPageIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        selectedItemColor: const Color.fromARGB(255, 255, 255, 255),
        unselectedItemColor: const Color.fromARGB(255, 18, 18, 18),
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }
}
