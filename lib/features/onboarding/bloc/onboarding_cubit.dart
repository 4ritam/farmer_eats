import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:farmer_eats/core/storage/storage_service.dart';

class OnboardingState {
  final int currentPage;
  final bool isLastPage;

  const OnboardingState({this.currentPage = 0, this.isLastPage = false});

  OnboardingState copyWith({int? currentPage, bool? isLastPage}) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      isLastPage: isLastPage ?? this.isLastPage,
    );
  }
}

class OnboardingCubit extends Cubit<OnboardingState> {
  final StorageService _storageService;
  static const String _onboardingCompleteKey = 'onboarding_complete';
  static const int totalPages = 3;

  OnboardingCubit({required StorageService storageService})
    : _storageService = storageService,
      super(const OnboardingState());

  void onPageChanged(int page) {
    emit(state.copyWith(currentPage: page, isLastPage: page == totalPages - 1));
  }

  Future<void> completeOnboarding() async {
    await _storageService.setBool(_onboardingCompleteKey, true);
  }

  static bool isOnboardingComplete(StorageService storageService) {
    return storageService.getBool(_onboardingCompleteKey) ?? false;
  }
}
