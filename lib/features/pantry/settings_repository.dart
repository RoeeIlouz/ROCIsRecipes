import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:rocis_recipes/features/prices/location_provider.dart';
import 'package:rocis_recipes/features/recipes/appliance.dart';

class SettingsRepository extends ChangeNotifier {
  SettingsRepository(this._box);

  static const _appliancesKey = 'appliances';
  static const _staplesKey = 'staples';
  static const _maxMinutesKey = 'maxMinutes';
  static const defaultMaxMinutes = 45;

  final Box _box;

  Set<Appliance> get appliances =>
      ((_box.get(_appliancesKey) as List?) ?? const [])
          .map((e) => applianceFromName(e as String))
          .whereType<Appliance>()
          .toSet();

  Future<void> setAppliances(Set<Appliance> value) async {
    await _box.put(_appliancesKey, value.map((e) => e.name).toList());
    notifyListeners();
  }

  /// Every kitchen has these; written only if the user never chose appliances.
  Future<void> seedAppliancesIfUnset() async {
    if (_box.containsKey(_appliancesKey)) return;
    await setAppliances({
      Appliance.stovetop,
      Appliance.oven,
      Appliance.microwave,
    });
  }

  Set<String> get stapleIds =>
      ((_box.get(_staplesKey) as List?) ?? const []).cast<String>().toSet();

  Future<void> setStapleIds(Set<String> value) async {
    await _box.put(_staplesKey, value.toList());
    notifyListeners();
  }

  /// Writes [defaults] only if the user has never saved a staples list.
  Future<void> seedStaplesIfUnset(Set<String> defaults) async {
    if (_box.containsKey(_staplesKey)) return;
    await setStapleIds(defaults);
  }

  /// Branch the user chose by hand per chain (chain id to branch id).
  Map<String, String> get manualStoreIds => {
    for (final e in ((_box.get('manualStores') as Map?) ?? const {}).entries)
      e.key as String: e.value as String,
  };

  Future<void> setManualStore(String chainId, String storeId) async {
    await _box.put('manualStores', {...manualStoreIds, chainId: storeId});
    notifyListeners();
  }

  /// The weekly menu: one entry per day, a recipe id, [kSkippedDay] text, or null for no dish.
  List<String?> get weekPlan => [
    for (final e in ((_box.get('weekPlan') as List?) ?? const []))
      (e as String).isEmpty ? null : e,
  ];

  Future<void> setWeekPlan(List<String?> plan) async {
    await _box.put('weekPlan', [for (final e in plan) e ?? '']);
    notifyListeners();
  }

  /// First day of the stored weekly menu.
  DateTime? get planStart {
    final raw = _box.get('planStart') as String?;
    return raw == null ? null : DateTime.tryParse(raw);
  }

  Future<void> setPlanStart(DateTime day) async {
    await _box.put('planStart', day.toIso8601String());
    notifyListeners();
  }

  /// Supermarket chain the weekly menu is priced at (null = the nearest one with prices).
  String? get planChainId => _box.get('planChain') as String?;

  Future<void> setPlanChain(String? chainId) async {
    if (chainId == null) {
      await _box.delete('planChain');
    } else {
      await _box.put('planChain', chainId);
    }
    notifyListeners();
  }

  /// When the app last looked for a newer recipe pack.
  DateTime? get lastRecipeCheck {
    final ms = _box.get('lastRecipeCheck') as int?;
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  Future<void> setLastRecipeCheck(DateTime when) =>
      _box.put('lastRecipeCheck', when.millisecondsSinceEpoch);

  /// The last position used to find stores, kept only on this device (and its area name, if picked).
  ({UserLocation location, String? label})? get savedLocation {
    final raw = _box.get('lastLocation');
    if (raw is! Map) return null;
    final lat = (raw['lat'] as num?)?.toDouble();
    final lng = (raw['lng'] as num?)?.toDouble();
    if (lat == null || lng == null) return null;
    return (
      location: UserLocation(lat: lat, lng: lng),
      label: raw['label'] as String?,
    );
  }

  Future<void> setSavedLocation(UserLocation? location, String? label) async {
    if (location == null) {
      await _box.delete('lastLocation');
    } else {
      await _box.put('lastLocation', {
        'lat': location.lat,
        'lng': location.lng,
        'label': label,
      });
    }
  }

  /// Ingredients the weekly menu keeps out entirely (dishes that use them are not suggested).
  Set<String> get excludedIngredientIds =>
      ((_box.get('excludedIngredients') as List?) ?? const [])
          .cast<String>()
          .toSet();

  Future<void> toggleExcludedIngredient(String ingredientId) async {
    final ids = excludedIngredientIds;
    ids.contains(ingredientId)
        ? ids.remove(ingredientId)
        : ids.add(ingredientId);
    await _box.put('excludedIngredients', ids.toList());
    notifyListeners();
  }

  /// Dishes the user never wants the weekly menu to suggest.
  Set<String> get hiddenRecipeIds =>
      ((_box.get('hiddenRecipes') as List?) ?? const []).cast<String>().toSet();

  Future<void> hideRecipe(String recipeId) async {
    await _box.put('hiddenRecipes', [...hiddenRecipeIds, recipeId]);
    notifyListeners();
  }

  /// Weekly food budget in NIS, or null when the user has not set one.
  int? get weeklyBudget => _box.get('weeklyBudget') as int?;

  Future<void> setWeeklyBudget(int? value) async {
    if (value == null) {
      await _box.delete('weeklyBudget');
    } else {
      await _box.put('weeklyBudget', value);
    }
    notifyListeners();
  }

  /// Whether the first-run setup was finished or skipped.
  bool get onboardingDone => (_box.get('onboardingDone') as bool?) ?? false;

  Future<void> setOnboardingDone(bool value) async {
    await _box.put('onboardingDone', value);
    notifyListeners();
  }

  /// How many people the user cooks for (1 to 8). Prices per serving and the planner use it.
  int get householdSize =>
      ((_box.get('householdSize') as int?) ?? 1).clamp(1, 8);

  Future<void> setHouseholdSize(int value) async {
    await _box.put('householdSize', value.clamp(1, 8));
    notifyListeners();
  }

  /// Ids of the dishes the user marked with a heart.
  Set<String> get favoriteIds =>
      ((_box.get('favorites') as List?) ?? const []).cast<String>().toSet();

  bool isFavorite(String recipeId) => favoriteIds.contains(recipeId);

  Future<void> toggleFavorite(String recipeId) async {
    final ids = favoriteIds;
    ids.contains(recipeId) ? ids.remove(recipeId) : ids.add(recipeId);
    await _box.put('favorites', ids.toList());
    notifyListeners();
  }

  /// The user's recipe collections ("Weeknight", "Baking"), in the order they were made, each with the
  /// ids of the recipes in it.
  Map<String, List<String>> get collections => {
    for (final e in ((_box.get('collections') as Map?) ?? const {}).entries)
      e.key as String: (e.value as List).cast<String>().toList(),
  };

  Future<void> _putCollections(Map<String, List<String>> value) async {
    await _box.put('collections', value);
    notifyListeners();
  }

  /// Adds an empty collection. A blank or existing name changes nothing.
  Future<void> addCollection(String name) async {
    final n = name.trim();
    final all = collections;
    if (n.isEmpty || all.containsKey(n)) return;
    await _putCollections({...all, n: []});
  }

  Future<void> deleteCollection(String name) async {
    final all = collections..remove(name);
    await _putCollections(all);
  }

  /// Names of the collections [recipeId] is in.
  Set<String> collectionsOf(String recipeId) => {
    for (final e in collections.entries)
      if (e.value.contains(recipeId)) e.key,
  };

  /// Puts [recipeId] in or out of collection [name]. A recipe put in a collection is also saved, so it
  /// shows in the recipe box.
  Future<void> setInCollection(String recipeId, String name, bool inIt) async {
    final all = collections;
    final ids = all[name];
    if (ids == null) return;
    ids.remove(recipeId);
    if (inIt) ids.add(recipeId);
    if (inIt && !isFavorite(recipeId)) {
      await _box.put('favorites', [...favoriteIds, recipeId]);
    }
    await _putCollections(all);
  }

  /// Version of the starter recipe pack last synced into the recipes box.
  int get starterVersion => (_box.get('starterVersion') as int?) ?? 0;

  Future<void> setStarterVersion(int value) =>
      _box.put('starterVersion', value);

  int get maxMinutes => (_box.get(_maxMinutesKey) as int?) ?? defaultMaxMinutes;

  Future<void> setMaxMinutes(int value) async {
    await _box.put(_maxMinutesKey, value);
    notifyListeners();
  }
}
