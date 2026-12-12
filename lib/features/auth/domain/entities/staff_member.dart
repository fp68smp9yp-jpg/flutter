class StaffMember {
  final String id;
  final String fullName;
  final String role;
  final String shiftTitle;

  const StaffMember({
    required this.id,
    required this.fullName,
    required this.role,
    required this.shiftTitle,
  });

  factory StaffMember.empty() => const StaffMember(
    id: '',
    fullName: '',
    role: '',
    shiftTitle: '',
  );
}