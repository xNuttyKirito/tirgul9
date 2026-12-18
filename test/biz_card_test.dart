import 'package:flutter_test/flutter_test.dart';
import 'package:bizcard_cloud/biz_card.dart';

void main() {
  test('Card document fields exclude the document ID', () {
    const card = BizCard(
      name: 'Example',
      job: 'Developer',
      phone: '',
      site: '',
    );
    final saved = card.withId('example-id');
    expect(saved.id, 'example-id');
    expect(saved.toMap(), card.toMap());
    expect(saved.toMap().containsKey('id'), isFalse);
  });
}
