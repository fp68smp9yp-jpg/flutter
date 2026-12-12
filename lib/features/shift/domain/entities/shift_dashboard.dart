class WaiterAssignment {
  final String waiterName;
  final List<String> tables;

  const WaiterAssignment({
    required this.waiterName,
    required this.tables,
  });
}

class ShiftBookingPreview {
  final String time;
  final String guestName;
  final String details;
  final String status;

  const ShiftBookingPreview({
    required this.time,
    required this.guestName,
    required this.details,
    required this.status,
  });
}

class ShiftDashboard {
  final bool hasData;
  final String title;
  final String subtitle;
  final int bookingsToday;
  final int guestsToday;
  final int occupiedTables;
  final int totalTables;
  final int activeOrders;
  final int readyOrders;
  final String alertMessage;
  final String adminName;
  final String kitchenName;
  final int waitersInShift;
  final List<String> freeTables;
  final String nextSeating;
  final List<WaiterAssignment> waiterAssignments;
  final List<ShiftBookingPreview> upcomingBookings;

  const ShiftDashboard({
    this.hasData = false,
    this.title = '',
    this.subtitle = '',
    this.bookingsToday = 0,
    this.guestsToday = 0,
    this.occupiedTables = 0,
    this.totalTables = 0,
    this.activeOrders = 0,
    this.readyOrders = 0,
    this.alertMessage = '',
    this.adminName = '',
    this.kitchenName = '',
    this.waitersInShift = 0,
    this.freeTables = const [],
    this.nextSeating = '',
    this.waiterAssignments = const [],
    this.upcomingBookings = const [],
  });
}
