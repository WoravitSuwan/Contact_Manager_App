class Contact {

  final int? id;
  final String name;
  final String phone;
  final String email;
  final String groupName;
  final String status;
  final String note;

  Contact({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.groupName,
    required this.status,
    required this.note,
  });

  Map<String, dynamic> toMap() {

final Map<String, dynamic> map = {
  'name': name,
  'phone': phone,
  'email': email,
  'groupName': groupName,
  'status': status,
  'note': note,
};

    if (id != null) {
      map['id'] = id!;
    }

    return map;
  }

  factory Contact.fromMap(Map<String, dynamic> map) {

    return Contact(
      id: map['id'],
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      groupName: map['groupName'] ?? '',
      status: map['status'] ?? '',
      note: map['note'] ?? '',
    );

  }

}