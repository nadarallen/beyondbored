import 'package:flutter/material.dart';
import '../models/room.dart';
import '../screens/booking_screen.dart';

class RoomCard extends StatelessWidget {
  final Room room;
  final String userId;

  const RoomCard({super.key, required this.room, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      child: ListTile(
        title: Text(room.name),
        subtitle: Text('Capacity: ${room.capacity}\nEquipment: ${room.equipment.join(", ")}'),
        trailing: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => BookingScreen(room: room, userId: userId)));
          },
          child: Text('Book'),
        ),
      ),
    );
  }
}
