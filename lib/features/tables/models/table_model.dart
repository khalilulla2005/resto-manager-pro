class TableModel {
  final String id;
  final int tableNumber;
  final TableStatus status;
  final int capacity;
  final String? activeOrderId;

  TableModel({
    required this.id,
    required this.tableNumber,
    required this.status,
    required this.capacity,
    this.activeOrderId,
  });

  factory TableModel.fromMap(Map<String, dynamic> map, String documentId) {
    return TableModel(
      id: documentId,
      tableNumber: map['tableNumber'] as int,
      status: TableStatus.values[map['status Index'] ?? 0],
      capacity: map['capacity'] as int? ?? 4,
      activeOrderId: map['activeOrderId'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'tableNumber': tableNumber,
      'status': status.index,
      'capacity': capacity,
      'activeOrderId': activeOrderId,
    };
  }
}

enum TableStatus { available, occupied, billed, reserved }