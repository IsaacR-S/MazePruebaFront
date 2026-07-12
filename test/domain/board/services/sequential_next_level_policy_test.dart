import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_arrow_maze/domain/board/services/next_level_policy.dart';
import 'package:flutter_arrow_maze/domain/board/services/sequential_next_level_policy.dart';
import 'package:flutter_arrow_maze/domain/board/value_objects/level_id.dart';

void main() {
  group('SequentialNextLevelPolicy', () {
    test('should_return_next_sequential_level_when_below_the_total', () {
      // Arrange
      const policy = SequentialNextLevelPolicy(totalLevels: 12);

      // Act
      final outcome = policy.nextAfter(LevelId('3'));

      // Assert
      expect(outcome, isA<NextLevelReady>());
      expect((outcome as NextLevelReady).level.value, '4');
    });

    test('should_report_campaign_complete_when_on_the_last_level', () {
      // Arrange
      const policy = SequentialNextLevelPolicy(totalLevels: 3);

      // Act
      final outcome = policy.nextAfter(LevelId('3'));

      // Assert
      expect(outcome, isA<CampaignComplete>());
    });

    test('should_report_campaign_complete_when_beyond_the_last_level', () {
      // Arrange
      const policy = SequentialNextLevelPolicy(totalLevels: 3);

      // Act
      final outcome = policy.nextAfter(LevelId('9'));

      // Assert
      expect(outcome, isA<CampaignComplete>());
    });

    test('should_advance_from_the_first_level', () {
      // Arrange
      const policy = SequentialNextLevelPolicy(totalLevels: 12);

      // Act
      final outcome = policy.nextAfter(LevelId('1'));

      // Assert
      expect((outcome as NextLevelReady).level.value, '2');
    });
  });
}
