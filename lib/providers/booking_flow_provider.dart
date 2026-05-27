import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dummy_data.dart';
import '../data/service_package_catalog.dart';
import '../models/service_package_model.dart';

class BookingFlowState {
  final ServiceModel? service;
  final String? bannerImageUrl;
  final String bookingCountLabel;
  final List<ServicePackageOption> packages;
  final List<ServiceAddonOption> addons;
  final ServicePackageOption? selectedPackage;
  final Map<String, int> addonQuantities;

  const BookingFlowState({
    this.service,
    this.bannerImageUrl,
    this.bookingCountLabel = '',
    this.packages = const [],
    this.addons = const [],
    this.selectedPackage,
    this.addonQuantities = const {},
  });

  BookingFlowState copyWith({
    ServiceModel? service,
    String? bannerImageUrl,
    String? bookingCountLabel,
    List<ServicePackageOption>? packages,
    List<ServiceAddonOption>? addons,
    ServicePackageOption? selectedPackage,
    Map<String, int>? addonQuantities,
  }) {
    return BookingFlowState(
      service: service ?? this.service,
      bannerImageUrl: bannerImageUrl ?? this.bannerImageUrl,
      bookingCountLabel: bookingCountLabel ?? this.bookingCountLabel,
      packages: packages ?? this.packages,
      addons: addons ?? this.addons,
      selectedPackage: selectedPackage ?? this.selectedPackage,
      addonQuantities: addonQuantities ?? this.addonQuantities,
    );
  }

  double get packagePrice => selectedPackage?.price ?? service?.price ?? 0;

  double get addonsTotal {
    double total = 0;
    for (final entry in addonQuantities.entries) {
      final addon = addons.cast<ServiceAddonOption?>().firstWhere(
            (item) => item?.id == entry.key,
            orElse: () => null,
          );
      if (addon != null) {
        total += addon.price * entry.value;
      }
    }
    return total;
  }

  double get subtotal => packagePrice + addonsTotal;
}

class BookingFlowNotifier extends StateNotifier<BookingFlowState> {
  BookingFlowNotifier() : super(const BookingFlowState());

  void startService(ServiceModel service) {
    final catalog = ServicePackageCatalog.forService(service);
    final recommendedPackage = catalog.packages.where((item) => item.recommended).isNotEmpty
        ? catalog.packages.firstWhere((item) => item.recommended)
        : catalog.packages.first;

    state = BookingFlowState(
      service: service,
      bannerImageUrl: catalog.bannerImageUrl,
      bookingCountLabel: catalog.bookingCountLabel,
      packages: catalog.packages,
      addons: catalog.addons,
      selectedPackage: recommendedPackage,
      addonQuantities: const {},
    );
  }

  void selectPackage(String packageId) {
    final match = state.packages.where((item) => item.id == packageId).toList();
    if (match.isEmpty) return;
    state = state.copyWith(selectedPackage: match.first);
  }

  void setAddonQuantity(String addonId, int quantity) {
    final updated = Map<String, int>.from(state.addonQuantities);
    if (quantity <= 0) {
      updated.remove(addonId);
    } else {
      updated[addonId] = quantity;
    }
    state = state.copyWith(addonQuantities: updated);
  }

  void toggleAddon(String addonId) {
    final current = state.addonQuantities[addonId] ?? 0;
    setAddonQuantity(addonId, current == 0 ? 1 : 0);
  }
}

final bookingFlowProvider = StateNotifierProvider<BookingFlowNotifier, BookingFlowState>((ref) {
  return BookingFlowNotifier();
});
