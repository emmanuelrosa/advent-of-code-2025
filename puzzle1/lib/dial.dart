import 'dart:io';

import 'package:puzzle1/types.dart';

class Dial {
  /// The current [Dial] position, within the range 0-99.
  int position;

  /// How many times a [Rotation] caused the [Dial] to end up on position 0.
  int zeroPositionCount = 0;

  /// How many times a steo within a [Rotation] caused the Dial to end up on position 0.
  int zeroTouchCount = 0;

  /// A debugging flag.
  bool printRotations;

  Dial(this.position, {this.printRotations = false});

  void _step(Direction direction) {
    switch (direction) {
      case Direction.right:
        final newPosition = position + 1;

        if (newPosition == 100) {
          position = 0;
        } else {
          position = newPosition;
        }
        break;
      case Direction.left:
        final newPosition = position - 1;

        if (newPosition == -1) {
          position = 99;
        } else {
          position = newPosition;
        }
        break;
    }

    if (position == 0) {
      zeroTouchCount++;
    }
  }

  void rotate(Rotation rotation) {
    final priorZeroCrossCount = zeroTouchCount;

    for (int i = 0; i < rotation.distance; i++) {
      _step(rotation.direction);
    }

    if (position == 0) {
      zeroPositionCount++;
    }

    final zeroTouchCountDiff = zeroTouchCount - priorZeroCrossCount;

    if (printRotations) {
      final directionString = switch (rotation.direction) {
        Direction.left => 'L',
        Direction.right => 'R',
      };

      stdout.write(
        'The dial rotated $directionString${rotation.distance} to point at $position.',
      );

      if (zeroTouchCountDiff > 0) {
        stdout.write(' During this rotation, it pointed at 0 ');
        if (zeroTouchCountDiff > 1) {
          stdout.writeln('$zeroTouchCountDiff times.');
        } else {
          stdout.writeln('once.');
        }
      } else {
        stdout.writeln('');
      }
    }
  }

  void rotateFromList(List<Rotation> rotations) {
    for (var rotation in rotations) {
      rotate(rotation);
    }
  }

  @override
  String toString() =>
      'Dial(position: ${position.toString()}, zeroPositionCount: $zeroPositionCount)';
}
