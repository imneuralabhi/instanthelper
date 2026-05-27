import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/service_package_model.dart';

class BookingCatalogData {
  final String bannerImageUrl;
  final String bookingCountLabel;
  final List<ServicePackageOption> packages;
  final List<ServiceAddonOption> addons;

  const BookingCatalogData({
    required this.bannerImageUrl,
    required this.bookingCountLabel,
    required this.packages,
    required this.addons,
  });
}

class ServicePackageCatalog {
  static BookingCatalogData forService(ServiceModel service) {
    final name = service.name.toLowerCase();
    final category = service.category.toLowerCase();

    if (category.contains('cleaning')) {
      return _cleaningCatalog(name, service);
    }
    if (category.contains('laundry')) {
      return _laundryCatalog(service);
    }
    if (category.contains('ac repair')) {
      return _acCatalog(name, service);
    }
    if (category.contains('repairs')) {
      return _repairsCatalog(name, service);
    }
    if (category.contains('painting')) {
      return _paintingCatalog(service);
    }
    if (category.contains('pest control')) {
      return _pestControlCatalog(service);
    }
    if (category.contains('salon') || category.contains('spa') || category.contains('beauty')) {
      return _salonSpaCatalog(service);
    }
    if (category.contains('handyman')) {
      return _handymanCatalog(service);
    }

    return _genericCatalog(service);
  }

  static BookingCatalogData _cleaningCatalog(String name, ServiceModel service) {
    if (name.contains('ac')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1635048424329-a9bfb146d4cc?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('basic', 'Basic AC Cleaning', 'Filter dusting, surface wipe-down, and airflow check.', 499, '45 min', 'Quick clean', Icons.cleaning_services_rounded),
          _pkg('deep', 'Deep AC Cleaning', 'Indoor unit wash, filter cleaning, and drainage flush.', 799, '60 min', 'Recommended', Icons.ac_unit_rounded, recommended: true),
          _pkg('full', 'Full AC Cleaning', 'Deep service with coil wash and performance verification.', 999, '90 min', 'Best value', Icons.wind_power_rounded),
          _pkg('coil', 'Coil Cleaning', 'Specialized coil cleaning for better cooling efficiency.', 649, '45 min', 'Fastest', Icons.autorenew_rounded),
          _pkg('filter', 'Filter Cleaning', 'Filter wash and sanitization for cleaner air.', 399, '30 min', 'Quick add', Icons.filter_alt_rounded),
          _pkg('repair', 'AC Repair', 'Inspection, diagnostics, and minor repair checks.', 1299, '90 min', 'Expert choice', Icons.handyman_rounded),
        ]),
        addons: _addons([
          _addon('fragrance', 'AC Fragrance Treatment', 'Fresh scent spray for cooling units.', 99, Icons.spa_rounded),
          _addon('coil-spray', 'Anti-bacterial Coil Spray', 'Hygienic spray for the cooling coil.', 149, Icons.local_florist_rounded),
          _addon('stabilizer', 'Stabilizer Check', 'Basic voltage and stabilizer inspection.', 129, Icons.bolt_rounded),
        ]),
      );
    }

    if (name.contains('kitchen')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('kitchen-basic', 'Kitchen Cleaning', 'Countertops, sink area, and visible surfaces.', 699, '60 min', 'Quick add', Icons.kitchen_rounded),
          _pkg('kitchen-deep', 'Deep Kitchen Cleaning', 'Stove, chimney, cabinets, and tile degreasing.', 999, '90 min', 'Recommended', Icons.restaurant_rounded, recommended: true),
          _pkg('chimney', 'Chimney & Hob Clean', 'Focused cleaning for chimney and hob surfaces.', 849, '75 min', 'Fastest', Icons.local_fire_department_rounded),
          _pkg('full-home', 'Full Home Cleaning', 'Kitchen plus room dusting, mopping, and sanitization.', 1499, '150 min', 'Best value', Icons.home_rounded),
          _pkg('balcony', 'Balcony Cleaning', 'Dust, wash, and scrub balcony surfaces.', 499, '40 min', 'Quick add', Icons.balcony_rounded),
          _pkg('bathroom', 'Bathroom Cleaning', 'Tiles, fixtures, and drain sanitization.', 599, '50 min', 'Most booked', Icons.bathtub_rounded),
        ]),
        addons: _standardCleaningAddons(),
      );
    }

    if (name.contains('bathroom')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1552321554-5fefe8c9ef14?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('bath-basic', 'Bathroom Cleaning', 'Tiles, fittings, and basic sanitization.', 499, '45 min', 'Quick add', Icons.bathtub_rounded),
          _pkg('bath-deep', 'Deep Bathroom Cleaning', 'Detailed scrub, anti-bacterial wash, and drain care.', 699, '60 min', 'Recommended', Icons.bathroom_rounded, recommended: true),
          _pkg('bath-full', 'Full Bathroom Sanitization', 'Deep scrub plus deodorizing and polish.', 899, '75 min', 'Best value', Icons.wash_rounded),
          _pkg('bath-anti', 'Anti-odor Treatment', 'Freshening and deodorizing treatment.', 399, '30 min', 'Fastest', Icons.air_rounded),
        ]),
        addons: _standardCleaningAddons(),
      );
    }

    if (name.contains('sofa')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('sofa-basic', 'Sofa Cleaning', 'Vacuuming and light stain removal.', 499, '60 min', 'Quick add', Icons.weekend_rounded),
          _pkg('sofa-deep', 'Deep Sofa Cleaning', 'Fabric shampoo and stain lifting treatment.', 799, '90 min', 'Recommended', Icons.cleaning_services_rounded, recommended: true),
          _pkg('sofa-premium', 'Premium Upholstery Care', 'Deep clean plus fabric protection finish.', 1099, '120 min', 'Best value', Icons.chair_rounded),
          _pkg('sofa-dry', 'Dry Foam Cleaning', 'Low-moisture sofa cleaning option.', 699, '75 min', 'Fastest', Icons.bubble_chart_rounded),
        ]),
        addons: _standardCleaningAddons(),
      );
    }

    if (name.contains('full home') || name.contains('home deep') || name.contains('home clean')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('home-basic', 'Basic Home Cleaning', 'Dusting, sweeping, and surface wipe-down.', 999, '90 min', 'Fastest', Icons.home_rounded),
          _pkg('home-deep', 'Deep Home Cleaning', 'Full room cleaning, mopping, and sanitization.', 1499, '120 min', 'Recommended', Icons.cleaning_services_rounded, recommended: true),
          _pkg('home-full', 'Full Home Cleaning', 'All rooms, kitchen, and bathroom deep cleaning.', 1999, '180 min', 'Best value', Icons.apartment_rounded),
          _pkg('home-sofa', 'Sofa Cleaning', 'Add-on focused sofa and upholstery care.', 699, '60 min', 'Most booked', Icons.weekend_rounded),
          _pkg('home-carpet', 'Carpet Cleaning', 'Carpet shampoo and stain treatment.', 599, '45 min', 'Quick add', Icons.texture_rounded),
          _pkg('home-balcony', 'Balcony Cleaning', 'Dust and wash balcony surfaces.', 499, '40 min', 'Quick add', Icons.outdoor_grill_rounded),
        ]),
        addons: _standardCleaningAddons(),
      );
    }

    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('clean-basic', 'Basic Cleaning', 'Essential cleaning with a quick room refresh.', 499, '45 min', 'Quick add', Icons.cleaning_services_rounded),
        _pkg('clean-deep', 'Deep Cleaning', 'Deeper scrub, dust removal, and surface sanitization.', 799, '60 min', 'Recommended', Icons.auto_awesome_rounded, recommended: true),
        _pkg('clean-full', 'Full Service Cleaning', 'Complete cleaning for homes and apartments.', 1299, '120 min', 'Best value', Icons.home_repair_service_rounded),
      ]),
      addons: _standardCleaningAddons(),
    );
  }

  static BookingCatalogData _laundryCatalog(ServiceModel service) {
    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1545173168-9f1947eebb7f?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('wash-fold', 'Wash & Fold', 'Fresh wash, drying, folding, and neat packing.', 199, '24 hrs', 'Most booked', Icons.local_laundry_service_rounded, recommended: true),
        _pkg('dry-clean', 'Dry Cleaning', 'Safe dry cleaning for delicate garments.', 349, '48 hrs', 'Recommended', Icons.dry_cleaning_rounded),
        _pkg('ironing', 'Ironing', 'Steam pressing for crisp everyday wear.', 149, '12 hrs', 'Quick add', Icons.iron_rounded),
        _pkg('express', 'Express Delivery', 'Faster turnaround and doorstep delivery.', 249, '12 hrs', 'Fastest', Icons.local_shipping_rounded),
        _pkg('premium-care', 'Premium Fabric Care', 'Gentle care for premium and designer fabric.', 399, '48 hrs', 'Best value', Icons.auto_awesome_rounded),
      ]),
      addons: [
        _addon('hanger-pack', 'Hanger Packing', 'Premium hanger packing for formal wear.', 49, Icons.checkroom_rounded),
        _addon('express-drop', 'Express Delivery', 'Priority delivery by the next slot.', 99, Icons.delivery_dining_rounded),
        _addon('fabric-spray', 'Fabric Freshener', 'Fresh scent spray after ironing.', 39, Icons.air_rounded),
      ],
    );
  }

  static BookingCatalogData _acCatalog(String name, ServiceModel service) {
    if (name.contains('install')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('install-basic', 'AC Installation', 'Single unit installation with standard mounting.', 1499, '90 min', 'Recommended', Icons.handyman_rounded, recommended: true),
          _pkg('install-premium', 'Premium Installation', 'Installation with precision leveling and wiring check.', 1999, '120 min', 'Best value', Icons.settings_ethernet_rounded),
          _pkg('install-relocate', 'AC Relocation', 'Safe unmounting, transport, and refitting.', 1799, '120 min', 'Most booked', Icons.local_shipping_rounded),
          _pkg('install-wiring', 'Electrical Setup Check', 'Electrical load and wiring inspection.', 799, '45 min', 'Quick add', Icons.electrical_services_rounded),
        ]),
        addons: _acAddons(),
      );
    }

    if (name.contains('gas')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1635048424329-a9bfb146d4cc?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('gas-basic', 'Gas Refill', 'Refrigerant top-up with basic checks.', 899, '60 min', 'Recommended', Icons.local_gas_station_rounded, recommended: true),
          _pkg('gas-leak', 'Leak Fix + Refill', 'Leak diagnosis, fixing, and refrigerant refill.', 1299, '90 min', 'Best value', Icons.build_circle_rounded),
          _pkg('gas-pressure', 'Gas Pressure Check', 'Pressure inspection with cooling verification.', 699, '45 min', 'Fastest', Icons.speed_rounded),
        ]),
        addons: _acAddons(),
      );
    }

    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1635048424329-a9bfb146d4cc?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('ac-basic', 'Basic AC Cleaning', 'Filter dusting, air-flow check, and dust removal.', 499, '45 min', 'Quick add', Icons.air_rounded),
        _pkg('ac-deep', 'Deep AC Cleaning', 'Indoor wash, filter rinse, and drainage flush.', 799, '60 min', 'Recommended', Icons.ac_unit_rounded, recommended: true),
        _pkg('ac-full', 'Full AC Cleaning', 'Complete deep clean with coil care and testing.', 999, '90 min', 'Best value', Icons.cleaning_services_rounded),
        _pkg('coil', 'Coil Cleaning', 'Specialized coil cleaning for better cooling.', 649, '45 min', 'Fastest', Icons.autorenew_rounded),
        _pkg('filter', 'Filter Cleaning', 'Filter wash and sanitization.', 399, '30 min', 'Most booked', Icons.filter_alt_rounded),
        _pkg('repair', 'AC Repair', 'Diagnostics and repair for cooling issues.', 1299, '90 min', 'Expert choice', Icons.handyman_rounded),
      ]),
      addons: _acAddons(),
    );
  }

  static BookingCatalogData _repairsCatalog(String name, ServiceModel service) {
    if (name.contains('plumb')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('plumb-basic', 'Plumbing Inspection', 'Tap, pipe, and leak inspection.', 399, '30 min', 'Quick add', Icons.plumbing_rounded),
          _pkg('plumb-leak', 'Leak Repair', 'Leak fixing with basic material support.', 499, '60 min', 'Recommended', Icons.water_damage_rounded, recommended: true),
          _pkg('plumb-pipe', 'Pipe Replacement', 'Partial pipe replacement and fitting.', 899, '90 min', 'Best value', Icons.water_drop_rounded),
          _pkg('plumb-drain', 'Drain Unclogging', 'Drain unclogging and flow check.', 699, '45 min', 'Fastest', Icons.waves_rounded),
        ]),
        addons: _repairAddons(),
      );
    }

    if (name.contains('elect')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('elec-basic', 'Electrical Inspection', 'Safety inspection for switches and sockets.', 399, '30 min', 'Fastest', Icons.electrical_services_rounded),
          _pkg('elec-fix', 'Electrical Fix', 'Wire, switch, and MCB repair support.', 599, '60 min', 'Recommended', Icons.electrical_services_rounded, recommended: true),
          _pkg('elec-install', 'Appliance Installation', 'Installation of fans, lights, and appliances.', 799, '75 min', 'Best value', Icons.electrical_services_outlined),
          _pkg('elec-full', 'Full Electrical Check', 'Detailed home electrical diagnosis.', 999, '90 min', 'Most booked', Icons.shield_outlined),
        ]),
        addons: _repairAddons(),
      );
    }

    if (name.contains('carp')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1581093806997-124204d9fa9d?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('carp-basic', 'Furniture Assembly', 'Basic assembly of small furniture pieces.', 499, '60 min', 'Quick add', Icons.chair_rounded),
          _pkg('carp-repair', 'Carpentry Repair', 'Door, cabinet, and wood repair support.', 699, '90 min', 'Recommended', Icons.carpenter_rounded, recommended: true),
          _pkg('carp-door', 'Door Fix', 'Door alignment, lock support, and hinges.', 599, '75 min', 'Fastest', Icons.door_front_door_rounded),
          _pkg('carp-premium', 'Premium Woodwork', 'Fine woodwork and furniture restoration.', 1299, '120 min', 'Best value', Icons.handyman_rounded),
        ]),
        addons: _repairAddons(),
      );
    }

    if (name.contains('appliance')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1517089596392-fb9a983b1f61?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('appliance-basic', 'Appliance Inspection', 'Diagnosis for common appliance issues.', 399, '45 min', 'Quick add', Icons.settings_rounded),
          _pkg('appliance-fix', 'Appliance Repair', 'Repair for washing machine, fridge, or microwave.', 799, '90 min', 'Recommended', Icons.build_circle_rounded, recommended: true),
          _pkg('appliance-install', 'Appliance Installation', 'Install and test a new appliance.', 699, '60 min', 'Most booked', Icons.electrical_services_rounded),
        ]),
        addons: _repairAddons(),
      );
    }

    if (name.contains('lock')) {
      return BookingCatalogData(
        bannerImageUrl: 'https://images.unsplash.com/photo-1556740749-887f6717d7e4?w=1200',
        bookingCountLabel: _bookingCountLabel(service),
        packages: _packages([
          _pkg('lock-basic', 'Lock Repair', 'Basic repair for door locks and latches.', 249, '30 min', 'Fastest', Icons.lock_rounded),
          _pkg('lock-install', 'Lock Installation', 'Install a new lock or latch system.', 499, '45 min', 'Recommended', Icons.vpn_key_rounded, recommended: true),
          _pkg('lock-premium', 'Security Upgrade', 'Premium lock setup and door safety check.', 799, '60 min', 'Best value', Icons.security_rounded),
        ]),
        addons: _repairAddons(),
      );
    }

    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1607472586893-edb57bdc0e39?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('repair-basic', 'Basic Repair', 'Quick inspection and minor fixes.', 399, '45 min', 'Fastest', Icons.build_rounded),
        _pkg('repair-standard', 'Standard Repair', 'Diagnosis, repair, and testing.', 699, '60 min', 'Recommended', Icons.handyman_rounded, recommended: true),
        _pkg('repair-premium', 'Premium Repair', 'Priority repair with stronger material support.', 999, '90 min', 'Best value', Icons.construction_rounded),
      ]),
      addons: _repairAddons(),
    );
  }

  static BookingCatalogData _paintingCatalog(ServiceModel service) {
    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1562259929-b4e1fd3aef09?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('paint-touchup', 'Touch-up Painting', 'Small cracks, corners, and spot touch-ups.', 799, '120 min', 'Quick add', Icons.format_paint_rounded),
        _pkg('paint-room', 'Single Room Paint', 'One room painting with neat finish.', 2999, '1-2 days', 'Recommended', Icons.house_rounded, recommended: true),
        _pkg('paint-full', 'Full Home Paint', 'Complete home painting with premium finish.', 8999, '3-7 days', 'Best value', Icons.home_work_rounded),
        _pkg('paint-door', 'Door Painting', 'Door painting and polish finish.', 799, '2-3 hrs', 'Fastest', Icons.door_front_door_rounded),
        _pkg('paint-exterior', 'Exterior Paint', 'Weatherproof exterior painting service.', 12999, '3-5 days', 'Most booked', Icons.villa_rounded),
      ]),
      addons: [
        _addon('primer', 'Primer Coat', 'Base primer for improved paint finish.', 499, Icons.layers_rounded),
        _addon('masking', 'Furniture Masking', 'Protect furniture and flooring.', 349, Icons.shield_moon_rounded),
        _addon('waterproof', 'Waterproof Treatment', 'Moisture protection for paint work.', 699, Icons.water_drop_rounded),
      ],
    );
  }

  static BookingCatalogData _pestControlCatalog(ServiceModel service) {
    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1551808525-51a94da548ce?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('cockroach', 'Cockroach Control', 'Kitchen-safe pest treatment for cockroaches.', 799, '45 min', 'Recommended', Icons.bug_report_rounded, recommended: true),
        _pkg('mosquito', 'Mosquito Treatment', 'Spray and trap-based mosquito control.', 999, '60 min', 'Most booked', Icons.coronavirus_rounded),
        _pkg('termite', 'Termite Control', 'Chemical treatment for termite-infested areas.', 1999, '90 min', 'Best value', Icons.hive_rounded),
        _pkg('bed-bug', 'Bed Bug Treatment', 'Deep treatment for bedding and soft furniture.', 1499, '75 min', 'Fastest', Icons.bed_rounded),
      ]),
      addons: [
        _addon('followup', 'Follow-up Visit', 'A second inspection and touch-up treatment.', 299, Icons.repeat_rounded),
        _addon('eco', 'Eco-friendly Chemicals', 'Low-odor, family-safe chemical pack.', 199, Icons.eco_rounded),
      ],
    );
  }

  static BookingCatalogData _salonSpaCatalog(ServiceModel service) {
    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('haircut', 'Haircut', 'Quick haircut with basic styling.', 299, '30 min', 'Fastest', Icons.content_cut_rounded),
        _pkg('facial', 'Facial', 'Glow facial with relaxing massage.', 699, '45 min', 'Recommended', Icons.face_retouching_natural_rounded, recommended: true),
        _pkg('massage', 'Massage', 'Full body relaxation massage.', 999, '60 min', 'Best value', Icons.self_improvement_rounded),
        _pkg('manicure', 'Manicure', 'Nail shaping and care.', 399, '35 min', 'Quick add', Icons.pan_tool_alt_rounded),
        _pkg('pedicure', 'Pedicure', 'Foot care and polish service.', 449, '40 min', 'Most booked', Icons.emoji_nature_rounded),
        _pkg('bridal', 'Bridal Package', 'Complete pre-event beauty service.', 4999, '3 hrs', 'Premium', Icons.celebration_rounded),
      ]),
      addons: [
        _addon('hairwash', 'Hair Wash', 'Premium wash before styling.', 99, Icons.water_rounded),
        _addon('premium', 'Premium Products', 'Better product range for sensitive skin.', 199, Icons.spa_rounded),
      ],
    );
  }

  static BookingCatalogData _handymanCatalog(ServiceModel service) {
    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('electrician', 'Electrician', 'Switches, wiring, and power issues.', 399, '45 min', 'Recommended', Icons.electrical_services_rounded, recommended: true),
        _pkg('plumbing', 'Plumbing', 'Leak and tap fixes at home.', 499, '60 min', 'Most booked', Icons.plumbing_rounded),
        _pkg('assembly', 'Furniture Assembly', 'Basic assembly and support.', 599, '60 min', 'Fastest', Icons.chair_rounded),
        _pkg('tv', 'TV Installation', 'Wall mount and setup.', 799, '60 min', 'Best value', Icons.tv_rounded),
        _pkg('appliance', 'Appliance Repair', 'Minor repair and diagnosis.', 799, '90 min', 'Quick add', Icons.settings_rounded),
      ]),
      addons: _repairAddons(),
    );
  }

  static BookingCatalogData _genericCatalog(ServiceModel service) {
    return BookingCatalogData(
      bannerImageUrl: 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=1200',
      bookingCountLabel: _bookingCountLabel(service),
      packages: _packages([
        _pkg('starter', 'Starter Package', 'Basic service with quick completion.', 499, '45 min', 'Fastest', Icons.flash_on_rounded),
        _pkg('plus', 'Plus Package', 'Balanced service with added detail.', 799, '60 min', 'Recommended', Icons.workspace_premium_rounded, recommended: true),
        _pkg('premium', 'Premium Package', 'Full service with top-priority handling.', 1299, '90 min', 'Best value', Icons.star_rounded),
      ]),
      addons: [
        _addon('priority', 'Priority Visit', 'Faster slot allocation.', 149, Icons.speed_rounded),
        _addon('tools', 'Premium Tools', 'Specialized toolkit upgrade.', 99, Icons.handyman_rounded),
      ],
    );
  }

  static List<ServiceAddonOption> _standardCleaningAddons() {
    return [
      _addon('fragrance', 'Fragrance Treatment', 'Fresh scent finishing for cleaned spaces.', 99, Icons.spa_rounded),
      _addon('room', 'Extra Room Cleaning', 'Add another room to the package.', 299, Icons.meeting_room_rounded),
      _addon('stain', 'Stain Removal', 'Extra care for stubborn stains.', 149, Icons.bubble_chart_rounded),
      _addon('balcony', 'Balcony Deep Scrub', 'Additional balcony wash and scrub.', 199, Icons.outdoor_grill_rounded),
    ];
  }

  static List<ServiceAddonOption> _acAddons() {
    return [
      _addon('fragrance', 'AC Fragrance Treatment', 'Fresh scent treatment for the unit.', 99, Icons.spa_rounded),
      _addon('coil-spray', 'Anti-bacterial Coil Spray', 'Hygienic spray for the coil.', 149, Icons.local_florist_rounded),
      _addon('stabilizer', 'Stabilizer Check', 'Voltage and stabilizer inspection.', 129, Icons.bolt_rounded),
    ];
  }

  static List<ServiceAddonOption> _repairAddons() {
    return [
      _addon('inspection', 'Detailed Inspection', 'Extended diagnosis and issue report.', 149, Icons.search_rounded),
      _addon('materials', 'Material Kit', 'Small screws, tape, and fixing materials.', 199, Icons.inventory_2_rounded),
      _addon('priority', 'Priority Support', 'Faster assignment and early visit.', 199, Icons.speed_rounded),
    ];
  }

  static List<ServicePackageOption> _packages(List<ServicePackageOption> packages) => packages;
  static List<ServiceAddonOption> _addons(List<ServiceAddonOption> addons) => addons;

  static ServicePackageOption _pkg(
    String id,
    String title,
    String description,
    double price,
    String duration,
    String badge,
    IconData icon, {
    bool recommended = false,
    Color? badgeColor,
  }) {
    return ServicePackageOption(
      id: id,
      title: title,
      description: description,
      price: price,
      duration: duration,
      features: const [
        'Instant selection',
        'Fast booking flow',
        'Subtle premium finish',
      ],
      badge: badge,
      badgeColor: badgeColor ?? const Color(0xFFE8470A),
      icon: icon,
      recommended: recommended,
    );
  }

  static ServiceAddonOption _addon(String id, String title, String description, double price, IconData icon) {
    return ServiceAddonOption(
      id: id,
      title: title,
      description: description,
      price: price,
      icon: icon,
    );
  }

  static String _bookingCountLabel(ServiceModel service) {
    final bookings = (service.reviewCount * 1.8).round();
    if (bookings >= 1000) {
      return '${(bookings / 1000).toStringAsFixed(1)}k+ bookings';
    }
    return '$bookings+ bookings';
  }
}
