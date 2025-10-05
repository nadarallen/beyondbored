import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/room.dart';



class BookingScreen extends StatefulWidget {
  final Room room;
  final String userId;
  const BookingScreen({super.key, required this.room, required this.userId});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book ${widget.room.name}')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.date_range),
              title: Text(_selectedDate == null ? 'Select Date' : '${_selectedDate!.toLocal()}'.split(' ')[0]),
              onTap: _pickDate,
            ),
            ListTile(
              leading: Icon(Icons.access_time),
              title: Text(_startTime == null ? 'Start Time' : _startTime!.format(context)),
              onTap: _pickStartTime,
            ),
            ListTile(
              leading: Icon(Icons.access_time),
              title: Text(_endTime == null ? 'End Time' : _endTime!.format(context)),
              onTap: _pickEndTime,
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _confirmBooking, child: Text('Confirm Booking')),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickStartTime() async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) setState(() => _startTime = picked);
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) setState(() => _endTime = picked);
  }

  Future<void> _confirmBooking() async {
    if (_selectedDate == null || _startTime == null || _endTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please select date, start & end time')));
      return;
    }

    final startDateTime = DateTime(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day, _startTime!.hour, _startTime!.minute);
    final endDateTime = DateTime(_selectedDate!.year, _selectedDate!.month, _selectedDate!.day, _endTime!.hour, _endTime!.minute);

    if (endDateTime.isBefore(startDateTime)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('End time must be after start time')));
      return;
    }

    final conflict = await _db
        .collection('bookings')
        .where('roomId', isEqualTo: widget.room.id)
        .where('startTime', isLessThan: endDateTime)
        .where('endTime', isGreaterThan: startDateTime)
        .get();

    if (conflict.docs.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Room is already booked for this time')));
      return;
    }

    await _db.collection('bookings').add({
      'roomId': widget.room.id,
      'userId': widget.userId,
      'startTime': startDateTime,
      'endTime': endDateTime,
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booking Confirmed')));
    Navigator.pop(context);
  }
}
