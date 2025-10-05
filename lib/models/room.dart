class Room {
  final String id;
  final String name;
  final int capacity;
  final List<String> equipment;

  Room({required this.id, required this.name, required this.capacity, required this.equipment});

  factory Room.fromMap(Map<String, dynamic> data, String documentId) {
    return Room(
      id: documentId,
      name: data['name'] ?? '',
      capacity: data['capacity'] ?? 0,
      equipment: List<String>.from(data['equipment'] ?? []),
    );
  }
}
