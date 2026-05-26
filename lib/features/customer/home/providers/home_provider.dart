import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../models/service_model.dart';
import '../../../../models/review_model.dart';

class HomeState {
  final List<ServiceModel> services;
  final List<ServiceModel> filteredServices;
  final List<OfferBannerModel> banners;
  final bool isLoading;
  final String? error;
  final String selectedCategory;
  final int nearbyWorkers;

  const HomeState({
    this.services = const [],
    this.filteredServices = const [],
    this.banners = const [],
    this.isLoading = true,
    this.error,
    this.selectedCategory = 'All',
    this.nearbyWorkers = 14,
  });

  HomeState copyWith({
    List<ServiceModel>? services,
    List<ServiceModel>? filteredServices,
    List<OfferBannerModel>? banners,
    bool? isLoading,
    String? error,
    String? selectedCategory,
    int? nearbyWorkers,
  }) {
    return HomeState(
      services: services ?? this.services,
      filteredServices: filteredServices ?? this.filteredServices,
      banners: banners ?? this.banners,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      nearbyWorkers: nearbyWorkers ?? this.nearbyWorkers,
    );
  }
}

class HomeProvider extends StateNotifier<HomeState> {
  HomeProvider() : super(const HomeState()) {
    loadServices();
    loadBanners();
  }

  Future<void> loadServices() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await Future.delayed(const Duration(milliseconds: 800));
      final jsonString = await rootBundle.loadString('assets/mock/mock_services.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      final services = jsonList.map((j) => ServiceModel.fromJson(j)).toList();
      state = state.copyWith(
        services: services,
        filteredServices: services,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadBanners() async {
    try {
      final jsonString = await rootBundle.loadString('assets/mock/mock_banners.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      final banners = jsonList.map((j) => OfferBannerModel.fromJson(j)).toList();
      state = state.copyWith(banners: banners);
    } catch (_) {}
  }

  void filterByCategory(String category) {
    if (category == 'All') {
      state = state.copyWith(
        selectedCategory: category,
        filteredServices: state.services,
      );
    } else {
      state = state.copyWith(
        selectedCategory: category,
        filteredServices: state.services.where((s) => s.category == category).toList(),
      );
    }
  }
}

final homeProvider = StateNotifierProvider<HomeProvider, HomeState>((ref) {
  return HomeProvider();
});
