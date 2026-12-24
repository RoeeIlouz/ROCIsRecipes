import 'package:flutter_test/flutter_test.dart';
import 'package:rocis_recipes/features/prices/location_provider.dart';
import 'package:rocis_recipes/features/prices/nearby_controller.dart';

import '../helpers/test_env.dart';

class _SwitchableLocationProvider implements LocationProvider {
  _SwitchableLocationProvider({
    this.status = LocationStatus.granted,
    this.location,
  });

  LocationStatus status;
  UserLocation? location;

  @override
  Future<LocationStatus> requestPermission() async => status;

  @override
  Future<UserLocation?> currentLocation() async => location;
}

void main() {
  const initialPoint = UserLocation(lat: 32.0, lng: 34.8);
  const refreshedPoint = UserLocation(lat: 31.77, lng: 35.21);

  test(
    'locate replaces an existing saved location, clears manualLabel, and saves',
    () async {
      UserLocation? savedLocation;
      String? savedLabel = 'untouched';
      var saveCalls = 0;

      final controller = NearbyController(
        FakeLocationProvider(location: refreshedPoint),
        initialLocation: initialPoint,
        initialLabel: 'דיזנגוף 65, תל אביב',
        onSaved: (loc, label) {
          saveCalls++;
          savedLocation = loc;
          savedLabel = label;
        },
      );

      await controller.locate();

      expect(controller.location, refreshedPoint);
      expect(controller.manualLabel, isNull);
      expect(controller.status, LocationStatus.granted);
      expect(controller.refreshFailure, isNull);
      expect(saveCalls, 1);
      expect(savedLocation, refreshedPoint);
      expect(savedLabel, isNull);
    },
  );

  test(
    'locate keeps previous location and label and sets refreshFailure on deny',
    () async {
      var saveCalls = 0;

      final controller = NearbyController(
        FakeLocationProvider(status: LocationStatus.denied, location: null),
        initialLocation: initialPoint,
        initialLabel: 'הרצל 33, אשקלון',
        onSaved: (_, _) => saveCalls++,
      );

      await controller.locate();

      expect(controller.location, initialPoint);
      expect(controller.manualLabel, 'הרצל 33, אשקלון');
      expect(controller.status, LocationStatus.granted);
      expect(controller.refreshFailure, LocationStatus.denied);
      expect(saveCalls, 0);
    },
  );

  test(
    'locate without initialLocation sets denied status and keeps refreshFailure null',
    () async {
      var saveCalls = 0;

      final controller = NearbyController(
        FakeLocationProvider(status: LocationStatus.denied, location: null),
        onSaved: (_, _) => saveCalls++,
      );

      await controller.locate();

      expect(controller.status, LocationStatus.denied);
      expect(controller.location, isNull);
      expect(controller.manualLabel, isNull);
      expect(controller.refreshFailure, isNull);
      expect(saveCalls, 0);
    },
  );

  test(
    'a subsequent successful locate clears refreshFailure and manualLabel',
    () async {
      final provider = _SwitchableLocationProvider(
        status: LocationStatus.denied,
        location: null,
      );
      final controller = NearbyController(
        provider,
        initialLocation: initialPoint,
        initialLabel: 'תל אביב',
      );

      await controller.locate();
      expect(controller.refreshFailure, LocationStatus.denied);
      expect(controller.location, initialPoint);
      expect(controller.manualLabel, 'תל אביב');

      provider.status = LocationStatus.granted;
      provider.location = refreshedPoint;

      await controller.locate();
      expect(controller.refreshFailure, isNull);
      expect(controller.location, refreshedPoint);
      expect(controller.manualLabel, isNull);
      expect(controller.status, LocationStatus.granted);
    },
  );
}
