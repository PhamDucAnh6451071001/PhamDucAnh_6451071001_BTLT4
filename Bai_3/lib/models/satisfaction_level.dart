import 'package:flutter/material.dart';

enum SatisfactionLevel { satisfied, neutral, unsatisfied }

extension SatisfactionLevelExtension on SatisfactionLevel {
  String get title {
    switch (this) {
      case SatisfactionLevel.satisfied:
        return 'Hài lòng';
      case SatisfactionLevel.neutral:
        return 'Bình thường';
      case SatisfactionLevel.unsatisfied:
        return 'Chưa hài lòng';
    }
  }

  String get subtitle {
    switch (this) {
      case SatisfactionLevel.satisfied:
        return 'Satisfied';
      case SatisfactionLevel.neutral:
        return 'Neutral';
      case SatisfactionLevel.unsatisfied:
        return 'Unsatisfied';
    }
  }

  IconData get icon {
    switch (this) {
      case SatisfactionLevel.satisfied:
        return Icons.sentiment_satisfied;
      case SatisfactionLevel.neutral:
        return Icons.sentiment_neutral;
      case SatisfactionLevel.unsatisfied:
        return Icons.sentiment_dissatisfied;
    }
  }
}
