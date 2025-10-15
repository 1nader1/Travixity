import 'package:flutter/material.dart';
import '../app_data.dart';
import 'package:travixity/models/trip.dart';
import 'package:travixity/screens/categories_screen.dart';
import 'package:travixity/screens/category_trips_sc.dart';
import '../screens/filters_sc.dart';
import '../screens/trip_ditails_sc.dart';
import '../screens/taps_sc.dart';
import './models/trip.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Map<String, bool> _filters = {
    'summer': false,
    'winter': false,
    'family': false,
  };

  List<Trip> _availableTrips = Trips_data;
  List<Trip> _favoriteTrips = [];

  void _changeFilters(Map<String, bool> filterData) {
    setState(() {
      _filters = filterData;

      _availableTrips = Trips_data.where((trip) {
        if (_filters['summer'] == true && trip.isInSummer != true) {
          return false;
        }
        if (_filters['winter'] == true && trip.isInWinter != true) {
          return false;
        }
        if (_filters['family'] == true && trip.isForFamilies != true) {
          return false;
        }
        return true;
      }).toList();
    });
  }

  void _manageFavorite(String tripId) {
    final existingIndex = _favoriteTrips.indexWhere(
      (trip) => trip.id == tripId,
    );
    if (existingIndex >= 0) {
      setState(() {
        _favoriteTrips.removeAt(existingIndex);
      });
     } else {
      setState(() {
        _favoriteTrips.add(Trips_data.firstWhere((trip) => trip.id == tripId));
      });
     } 
    }

  bool _isFavorite(String id){
    return _favoriteTrips.any((trip)=> trip.id == id);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travixity',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 102, 255, 88),
          secondary: const Color.fromARGB(255, 16, 16, 16),
        ),
        scaffoldBackgroundColor: const Color(0xFF161616),
        fontFamily: 'Lalezar',
        textTheme: ThemeData().textTheme.copyWith(
          headlineLarge: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: 24,
            fontFamily: 'Lalezar',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) => TapsSc(_favoriteTrips),
        CategoryTripsSc.routeName: (ctx) => CategoryTripsSc(_availableTrips),
        TripDitailsSc.routeName: (ctx) => TripDitailsSc(_manageFavorite, _isFavorite),
        FiltersSc.routeName: (ctx) => FiltersSc(_filters, _changeFilters),
      },
    );
  }
}