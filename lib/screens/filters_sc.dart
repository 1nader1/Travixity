import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class FiltersSc extends StatefulWidget {
  static const routeName = '/filters';

  final Function saveFilters;
  final Map<String, bool> currentFilters;

  FiltersSc(this.currentFilters, this.saveFilters);

  @override
  State<FiltersSc> createState() => _FiltersScState();
}

class _FiltersScState extends State<FiltersSc> {
  var _Summer = false;
  var _Winter = false;
  var _Families = false;

  @override
  void initState() {
    super.initState();
    _Summer = widget.currentFilters['summer'] ?? false;
    _Winter = widget.currentFilters['winter'] ?? false;
    _Families = widget.currentFilters['family'] ?? false;
  }

  Widget buildTile(
    String title,
    String subtitle,
    bool currentValue,
    Function(bool) updateValue,
  ) {
    return SwitchListTile(
      title: Text(
        title,
        style: TextStyle(
          fontFamily: 'Lalezar',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.white70)),
      value: currentValue,
      onChanged: updateValue,
      activeColor: Theme.of(context).colorScheme.secondary,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Filters'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () {
              widget.saveFilters({
                'summer': _Summer,
                'winter': _Winter,
                'families': _Families,
              });
            },
          ),
        ],
        titleTextStyle: Theme.of(context).textTheme.headlineLarge,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      drawer: AppDrawer(),
      body: Container(
        color: Theme.of(context).colorScheme.primary,
        child: Column(
          children: [
            SizedBox(height: 7),
            Expanded(
              child: ListView(
                children: [
                  buildTile(
                    'In Summer',
                    'Only include summer trips.',
                    _Summer,
                    (newValue) {
                      setState(() {
                        _Summer = newValue;
                      });
                    },
                  ),
                  buildTile(
                    'In Winter',
                    'Only include winter trips.',
                    _Winter,
                    (newValue) {
                      setState(() {
                        _Winter = newValue;
                      });
                    },
                  ),
                  buildTile(
                    'For Families',
                    'Only include trips for families.',
                    _Families,
                    (newValue) {
                      setState(() {
                        _Families = newValue;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
