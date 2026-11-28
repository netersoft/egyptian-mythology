import '../../models/quiz_theme.dart';

abstract class PrefKeys {
  static const locale = 'appLocale';
  static const firstOpening = 'appFirstOpening';
  static const enableNotifications = 'enableNotifications';
  static const bestScore = 'bestScore';
  static const musicEnabled = 'musicEnabled';
  static const soundEnabled = 'soundEnabled';

  /// Set once the in-app review sheet was requested (see ReviewService).
  static const reviewRequested = 'reviewRequested';

  /// When the in-app review sheet was requested (ms since epoch), the store dialog waits after it.
  static const reviewRequestedAt = 'reviewRequestedAt';

  /// How many times the store dialog was shown, and when last (ms since epoch).
  static const rateDialogCount = 'rateDialogCount';
  static const rateDialogLastAt = 'rateDialogLastAt';

  /// The user rated, or asked not to be asked again.
  static const rateDone = 'rateDone';

  // The full game keeps the legacy key, so the record set before themes
  // existed carries over.
  static String bestScoreFor(QuizTheme theme) => theme == QuizTheme.all ? bestScore : '${bestScore}_${theme.name}';

  static String docLastItem(String categoryFolder) => 'docLastItem_$categoryFolder';
  static String docLastOffset(String categoryFolder) => 'docLastOffset_$categoryFolder';
}
