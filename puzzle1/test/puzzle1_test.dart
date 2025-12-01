import 'package:puzzle1/data.dart';
import 'package:puzzle1/dial.dart';
import 'package:puzzle1/types.dart';
import 'package:test/test.dart';

/// These are the example rotations, not the rotations generated for me only.
/// Those are in data.dart.
final exampleRotations = [
  (direction: Direction.left, distance: 68),
  (direction: Direction.left, distance: 30),
  (direction: Direction.right, distance: 48),
  (direction: Direction.left, distance: 5),
  (direction: Direction.right, distance: 60),
  (direction: Direction.left, distance: 55),
  (direction: Direction.left, distance: 1),
  (direction: Direction.left, distance: 99),
  (direction: Direction.right, distance: 14),
  (direction: Direction.left, distance: 82),
];

void main() {
  test('example 1', () {
    final dial = Dial(50);

    dial.rotateFromList(exampleRotations);
    expect(dial.zeroPositionCount, 3);
    expect(dial.zeroTouchCount, 6);
  });

  test('example 2', () {
    final dial = Dial(50);

    dial.rotate((direction: Direction.right, distance: 1000));
    expect(dial.zeroPositionCount, 0);
    expect(dial.zeroTouchCount, 10);
  });

  test('puzzle', () {
    final dial = Dial(50);

    // rotations is imported from data.dart
    dial.rotateFromList(rotations);
    expect(dial.zeroPositionCount, 989);
    expect(dial.zeroTouchCount, 5941);
  });
}
