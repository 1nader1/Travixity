import 'package:flutter/material.dart';
import '../models/trip.dart';
import '../widgets/trip_item.dart';

class CategoryTripsSc extends StatefulWidget {
  static const routeName = '/category-trips';

  final List<Trip> availableTrips;

  CategoryTripsSc(this.availableTrips);

  @override
  State<CategoryTripsSc> createState() => _CategoryTripsScState();
}

class _CategoryTripsScState extends State<CategoryTripsSc> {
  String? categoryTitle;
  List<Trip> displayTrips = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (categoryTitle == null) {
      final routeArgs =
          ModalRoute.of(context)!.settings.arguments as Map<String, String>;
      final categoryId = routeArgs['id'];
      categoryTitle = routeArgs['title'];
      displayTrips = widget.availableTrips.where((trip) {
        return trip.categories.contains(categoryId);
      }).toList();
    }
  }

  void _removeTrip(String tripId) {
    setState(() {
      displayTrips.removeWhere((trip) => trip.id == tripId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryTitle ?? 'Trips'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: displayTrips.isEmpty
          ? Center(
              child: Text(
                'No trips found',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            )
          : ListView.builder(
              itemBuilder: (ctx, index) {
                return TripItem(
                  id: displayTrips[index].id,
                  title: displayTrips[index].title, 
                  imageUrl: displayTrips[index].imageUrl,
                  duration: displayTrips[index].duration,
                  tripType: displayTrips[index].tripType,
                  season: displayTrips[index].season,
                  // removeItem: _removeTrip,
                );
              },
              itemCount: displayTrips.length,
            ),
    );
  }
}
