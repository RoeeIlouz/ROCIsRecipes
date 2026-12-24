import 'package:flutter/foundation.dart';
import 'package:rocis_recipes/features/prices/location_provider.dart';

/// Holds the result of asking for the user's location. Nothing is requested
/// until [locate] is called, and the position never leaves the device.
class NearbyController extends ChangeNotifier {
  NearbyController(
    this._provider, {
    UserLocation? initialLocation,
    String? initialLabel,
    this.onSaved,
  }) {
    if (initialLocation != null) {
      location = initialLocation;
      manualLabel = initialLabel;
      status = LocationStatus.granted;
    }
  }

  final LocationProvider _provider;

  /// Called with the position (and the area name, when picked by hand) so it can be kept on this
  /// device and used again next time. It is never sent anywhere.
  final void Function(UserLocation? location, String? label)? onSaved;

  LocationStatus? status;
  UserLocation? location;
  bool loading = false;

  /// Name of the area picked by hand, when the user did not share the device location.
  String? manualLabel;

  /// Why the last attempt to refresh the device location failed while an earlier point (saved or
  /// picked by hand) was kept in use. Null when the last attempt worked or nothing was kept.
  LocationStatus? refreshFailure;

  /// Uses a point chosen by hand (the position never leaves the device).
  void setManual(UserLocation point, String label) {
    location = point;
    status = LocationStatus.granted;
    manualLabel = label;
    refreshFailure = null;
    onSaved?.call(point, label);
    notifyListeners();
  }

  /// Reads the device location now, also when a saved or hand-picked point is already in use. When
  /// that fails, an earlier point is kept (and [refreshFailure] says why) instead of being lost.
  Future<void> locate() async {
    if (loading) return;
    loading = true;
    notifyListeners();
    var result = await _provider.requestPermission();
    UserLocation? position;
    if (result == LocationStatus.granted) {
      position = await _provider.currentLocation();
      if (position == null) result = LocationStatus.unavailable;
    }
    if (position == null && location != null) {
      refreshFailure = result;
    } else {
      status = result;
      location = position;
      manualLabel = null;
      refreshFailure = null;
      if (position != null) onSaved?.call(position, null);
    }
    loading = false;
    notifyListeners();
  }
}
