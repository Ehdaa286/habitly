import 'package:uuid/uuid.dart';

class IdHelper {
  static final _u = Uuid();
  static String id() => _u.v4();
}
