import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_view_model.freezed.dart';
part 'home_view_model.g.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({@Default('CargaUY') String title}) = _HomeState;
}

/// ViewModel for the home screen.
///
/// Repositories are injected with `ref.watch(xRepositoryProvider)` inside
/// [build]; public methods are the actions the UI can trigger.
@riverpod
class HomeViewModel extends _$HomeViewModel {
  @override
  HomeState build() => const HomeState();
}
