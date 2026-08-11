# safe_json_annotation

[![pub package](https://img.shields.io/pub/v/safe_json_annotation.svg)](https://pub.dev/packages/safe_json_annotation)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Runtime companion for [`safe_json_serializable`][pkg] — the tolerant parse
helpers (`safeInt`, `safeString`, …) that its generated code calls, plus a
re-export of [`json_annotation`][ja] so this is the only serialization import
your models need.

Add it to your `dependencies` and see the [`safe_json_serializable`
README][pkg] for full setup and behaviour.

```yaml
dependencies:
  safe_json_annotation: ^0.2.2

dev_dependencies:
  safe_json_serializable: ^0.3.0
  build_runner: ^2.4.0
```

```dart
import 'package:safe_json_annotation/safe_json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User { /* … */ }
```

[pkg]: https://pub.dev/packages/safe_json_serializable
[ja]: https://pub.dev/packages/json_annotation

## License

MIT — see [LICENSE](LICENSE).
