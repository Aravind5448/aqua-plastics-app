class Machine {
  final String id;
  final String name;
  final bool active;

  Machine({required this.id, required this.name, this.active = true});

  factory Machine.fromJson(Map<String, dynamic> json) {
    return Machine(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      active: json['active'] ?? true,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'active': active};

  static List<Machine> get defaults => [
        Machine(id: 'AIMM002', name: 'SJ 120'),
        Machine(id: 'AIMM005', name: 'HM 88'),
        Machine(id: 'AIMM007', name: 'SIGMA 80'),
        Machine(id: 'AIMM008', name: 'ENGEL 80'),
        Machine(id: 'AIMM009', name: 'FM 100'),
        Machine(id: 'AIMM010', name: 'FM 150'),
        Machine(id: 'AIMM011', name: 'FM 110 I'),
        Machine(id: 'AIMM012', name: 'FM 110 II'),
        Machine(id: 'AIMM013', name: 'FM 200'),
        Machine(id: 'AIMM014', name: 'ENGEL 100'),
        Machine(id: 'AIMM015', name: 'TKC 85'),
        Machine(id: 'AIMM016', name: 'ENGEL 50'),
        Machine(id: 'AIMM017', name: 'ENGEL 120'),
        Machine(id: 'AIMM018', name: 'ENGEL 200'),
      ];
}
