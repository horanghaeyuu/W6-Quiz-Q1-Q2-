/// Personal settings: every student gets different validation limits.
/// TODO(P1): put YOUR student ID here (digits only). Everything else is computed.
const studentId = '67108480';

int _digit(int fromEnd) =>
    int.parse(studentId[studentId.length - 1 - fromEnd]);

final int minTitle = 3 + _digit(0) % 3;

final int maxPages = 300 + 100 * (_digit(1) % 5);
