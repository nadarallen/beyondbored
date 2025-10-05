import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/room.dart';
import '../widgets/room_card.dart';

class HomeScreen extends StatelessWidget {
  final String userId;
  HomeScreen({super.key, required this.userId});

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Meeting Rooms')),
      body: StreamBuilder<QuerySnapshot>(
        stream: _db.collection('rooms').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final rooms = snapshot.data!.docs.map((doc) => Room.fromMap(doc.data() as Map<String, dynamic>, doc.id)).toList();
          return ListView.builder(
            itemCount: rooms.length,
            itemBuilder: (context, index) => RoomCard(room: rooms[index], userId: userId),
          );
        },
      ),
    );
  }
}
