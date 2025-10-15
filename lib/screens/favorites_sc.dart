import 'package:flutter/material.dart';
import 'package:travixity/widgets/trip_item.dart';
import '../models/trip.dart';

class FavoritesSc extends StatelessWidget {
  final List<Trip> favorieteTrips;

  FavoritesSc(this.favorieteTrips);

  @override
  Widget build(BuildContext context) {
    if (favorieteTrips.isEmpty) {
      return Center(
        child: Text(
          'you dont have Favorites yet',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      );
    } else {
      return ListView.builder(
        itemBuilder: (ctx, index) {
          return TripItem(
            id: favorieteTrips[index].id,
            title: favorieteTrips[index].title,
            imageUrl: favorieteTrips[index].imageUrl,
            duration: favorieteTrips[index].duration,
            tripType: favorieteTrips[index].tripType,
            season: favorieteTrips[index].season,
            // removeItem: _removeTrip,
          );
        },
        itemCount: favorieteTrips.length,
      );
    }
  }
}
