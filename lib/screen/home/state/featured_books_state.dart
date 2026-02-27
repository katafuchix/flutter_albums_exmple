import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../app/model/album.dart';

part 'featured_books_state.freezed.dart';

@freezed
abstract class FeaturedBooksState with _$FeaturedBooksState {
  const factory FeaturedBooksState({
    @Default(ScreenState.initial()) ScreenState screen,
    @Default(DialogState.idle()) DialogState dialog,
  }) = _FeaturedBooksState;
}

@freezed
sealed class ScreenState with _$ScreenState {
  const factory ScreenState.initial() = ScreenInitial;

  const factory ScreenState.loading() = ScreenLoading;

  const factory ScreenState.success({required List<Album> results}) =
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
