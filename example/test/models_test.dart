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

  group('non-null List -> empty instead of throwing', () {
    test('missing key', () {
      final t = Team.fromJson({'lead': {}});
      expect(t.counts, isEmpty);
      expect(t.members, isEmpty);
    });
    test('wrong shape (object/scalar where a list was declared)', () {
      final t = Team.fromJson({
        'counts': {'a': 1},
        'members': 'nope',
        'lead': {},
      });
      expect(t.counts, isEmpty);
      expect(t.members, isEmpty);
    });
    test('the empty list keeps its element type (not List<dynamic>)', () {
      final t = Team.fromJson({'lead': {}});
      expect(t.counts, isA<List<int>>());
      expect(t.members, isA<List<Address?>>());
    });
    test('a good list is still parsed element-wise', () {
      final t = Team.fromJson({
        'counts': ['1', 2],
        'members': [
          {'city': 'HN'},
          'garbage',
        ],
        'lead': {'city': 'SG'},
      });
      expect(t.counts, [1, 2]);
      expect(t.members.first?.city, 'HN');
      expect(t.members.last, isNull); // bad element -> null, list survives
      expect(t.lead.city, 'SG');
    });
  });

  group('non-null model stays fail-fast, with a clear error', () {
    test('missing throws FormatException, not a bare cast TypeError', () {
      expect(
        () => Team.fromJson({}),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            contains('Address'),
          ),
        ),
      );
    });
    test('wrong shape throws FormatException', () {
      expect(() => Team.fromJson({'lead': 'not a map'}), throwsFormatException);
    });
  });

  test('a non-null element inside a list still fails loud', () {
    // `List<int>` cannot hold a null, so an unparseable element has no
    // neutral value to fall back to — only the list *container* defaults.
    expect(
      () => Team.fromJson({
        'counts': ['abc'],
        'lead': {},
      }),
      throwsFormatException,
    );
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
