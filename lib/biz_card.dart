import 'package:cloud_firestore/cloud_firestore.dart';

class BizCard {
  final String id;
  final String name;
  final String job;
  final String phone;
  final String site;

  const BizCard({
    this.id = '',
    required this.name,
    required this.job,
    required this.phone,
    required this.site,
  });

  Map<String, dynamic> toMap() {
    return {'name': name, 'job': job, 'phone': phone, 'site': site};
  }

  factory BizCard.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return BizCard(
      id: doc.id,
      name: (data['name'] ?? '').toString(),
      job: (data['job'] ?? '').toString(),
      phone: (data['phone'] ?? '').toString(),
      site: (data['site'] ?? '').toString(),
    );
  }

  BizCard withId(String newId) {
    return BizCard(id: newId, name: name, job: job, phone: phone, site: site);
  }
}
