import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../app/model/track.dart';

part 'best_seller_books_state.freezed.dart';

@freezed
abstract class BestSellerBooksState with _$BestSellerBooksState {
  const factory BestSellerBooksState({
    @Default(ScreenState.initial()) ScreenState screen,
    @Default(DialogState.idle()) DialogState dialog,
  }) = _BestSellerBooksState;
}

@freezed
sealed class ScreenState with _$ScreenState {
  const factory ScreenState.initial() = ScreenInitial;

  const factory ScreenState.loading() = ScreenLoading;

  const factory ScreenState.success({required List<Track> results}) =
      ScreenSuccess;

  const factory ScreenState.error({required String message}) = ScreenError;
}

@freezed
sealed class DialogState with _$DialogState {
  const factory DialogState.idle() = DialogIdle;

  const factory DialogState.loading() = DialogLoading;

  const factory DialogState.success(String message) = DialogSuccess;

  const factory DialogState.error(String message) = DialogError;
}
