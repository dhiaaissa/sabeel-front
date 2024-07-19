import 'package:flutter/material.dart';

class RecommendedEventsCard extends StatelessWidget {
  const RecommendedEventsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Événements recommandés',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                   
                  },
                  child: Text(
                    'Voir tout',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildEventCard(
                    context,
                    title: 'Intégration JCI',
                    location: 'Bâtiment IAC',
                    time: '10:00AM - 12:00AM',
                    color: Colors.purple,
                  ),
                  _buildEventCard(
                    context,
                    title: 'bibliothèque humaine',
                    location: 'Bâtiment IAC',
                    time: '10:00AM - 12:00AM',
                    color: Colors.blue,
                  ),
                  _buildEventCard(
                    context,
                    title: 'Integration ABC',
                    location: 'Bâtiment IAC',
                    time: '10:00AM - 12:00AM',
                    color: Colors.orange,
                  ),
               
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(BuildContext context,
      {required String title,
      required String location,
      required String time,
      required Color color}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        width: 180, // Fixed width for each card
        height: 200, // Fixed height for each card
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8.0),
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.white, size: 16.0),
                  SizedBox(width: 4.0),
                  Text(
                    location,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.0),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.white, size: 16.0),
                  SizedBox(width: 4.0),
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: color,
                    backgroundColor: Colors.white, // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Obtenir un billet',
                    style: TextStyle(color: color),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
