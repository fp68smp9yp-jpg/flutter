class StaffUser {
  final String fullName;
  final String roleLabel;
  final String? email;

  const StaffUser({
    required this.fullName,
    required this.roleLabel,
    this.email,
  });

  factory StaffUser.fromJson(Map<String, dynamic> json) {
    final userObj = json['profile'] is Map<String, dynamic>
        ? json['profile'] as Map<String, dynamic>
        : json['user'] is Map<String, dynamic>
        ? json['user'] as Map<String, dynamic>
        : json;

    final firstName = userObj['first_name']?.toString().trim() ?? '';
    final lastName = userObj['last_name']?.toString().trim() ?? '';
    final combinedName = '$firstName $lastName'.trim();

    final rawName =
        userObj['full_name']?.toString().trim() ??
        userObj['name']?.toString().trim() ??
        (combinedName.isNotEmpty ? combinedName : '');

    final rawRole =
        userObj['role_display']?.toString().trim() ??
        userObj['role_name']?.toString().trim() ??
        userObj['role']?.toString().trim() ??
        '';

    return StaffUser(
      fullName: rawName.isNotEmpty ? rawName : 'Сотрудник',
      roleLabel: _formatRole(rawRole),
      email: userObj['email']?.toString(),
    );
  }

  static String _formatRole(String role) {
    switch (role.toLowerCase()) {
      case 'owner':
      case 'владелец':
        return 'Владелец';
      case 'manager':
      case 'менеджер':
        return 'Менеджер';
      case 'waiter':
      case 'официант':
        return 'Официант';
      default:
        return role.isNotEmpty ? role : 'Сотрудник';
    }
  }
}
