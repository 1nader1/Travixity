import 'package:flutter/material.dart';
import 'package:travixity/app_data.dart';

class TripDitailsSc extends StatelessWidget {
  static const routeName = '/trip-details';

  final Function manageFavoriete;
  final Function isFavorite;

  TripDitailsSc(this.manageFavoriete, this.isFavorite);

  Widget buildSectionTitle(BuildContext context, String textTitle) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(textTitle, style: Theme.of(context).textTheme.headlineLarge),
    );
  }

  Widget buildListViewContainer(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 47, 136, 41),
        borderRadius: BorderRadius.circular(15),
      ),
      height: 200,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final tripId = args?['id'] as String? ?? '';
    final selectedTrip = Trips_data.firstWhere((trip) => trip.id == tripId);
    return Scaffold(
      appBar: AppBar(
        title: Text('${selectedTrip.title}'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              child: Image.network(selectedTrip.imageUrl, fit: BoxFit.cover),
            ),
            SizedBox(height: 10),
            buildSectionTitle(context, 'Details'),

            buildListViewContainer(
              ListView.builder(
                itemCount: selectedTrip.activities.length,
                itemBuilder: (ctx, index) => Card(
                  elevation: 0,
                  color: Color.fromARGB(255, 47, 136, 41),
                  child: Text(
                    selectedTrip.activities[index],
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),
            buildSectionTitle(context, 'Daily Schedule'),
            buildListViewContainer(
              ListView.builder(
                itemCount: selectedTrip.program.length,
                itemBuilder: (ctx, index) => Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(child: Text('Day ${index + 1}')),
                      title: Text(
                        selectedTrip.program[index],
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Divider(color: const Color.fromARGB(255, 66, 66, 66)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(
          isFavorite(tripId) ? Icons.star : Icons.star_border_outlined
        ),
        onPressed: () => manageFavoriete(tripId),
      ),
    );
  }
}
