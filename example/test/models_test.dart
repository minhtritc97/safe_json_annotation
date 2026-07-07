import 'package:safe_json_serializable_example/models.dart';
import 'package:test/test.dart';

void main() {
  test('coercion still works for non-null (type mismatch is safe)', () {
    final u = User.fromJson({'count': '42', 'name': 123});
    expect(u.count, 42); // "42" -> 42
    expect(u.name, '123'); // 123 -> "123"
  });

  test('nullable preserves null / tolerates garbage', () {
    final u = User.fromJson({'count': 1, 'name': 'a', 'id': 'abc'});
    expect(u.id, isNull);
  });

  group('non-null WITHOUT default -> fail-fast', () {
    test('missing throws', () {
      expect(() => User.fromJson({'name': 'a'}), throwsFormatException);
    });
    test('unparseable throws', () {
      expect(
        () => User.fromJson({'count': 'abc', 'name': 'a'}),
        throwsFormatException,
      );
    });
  });

  group('non-null WITH @JsonKey(defaultValue:) -> fallback', () {
    test('unparseable int uses default 99', () {
      final u = User.fromJson({'count': 1, 'name': 'a', 'level': 'abc'});
      expect(u.level, 99);
    });
    test('missing string uses default ""', () {
      final u = User.fromJson({'count': 1, 'name': 'a'});
      expect(u.tag, '');
    });
  });

  test('lists and nested still guarded', () {
    final u = User.fromJson({
      'count': 1,
      'name': 'a',
      'scores': ['1', 'x', 2],
      'home': 'not a map',
    });
    expect(u.scores, [1, null, 2]);
    expect(u.home, isNull);
  });
}
