// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ROCIs Recipes';

  @override
  String get settings => 'Settings';

  @override
  String get theme => 'Theme';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark (Slate)';

  @override
  String get amoledTheme => 'AMOLED (Pure Black)';

  @override
  String get glassmorphism => 'Glassmorphism';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get offlineMode => 'Offline Mode Active';

  @override
  String get pantryTitle => 'My kitchen';

  @override
  String get pantryInputHint => 'Type an ingredient';

  @override
  String get addIngredient => 'Add';

  @override
  String get pickFromList => 'Pick from list';

  @override
  String get pantryEmpty => 'Nothing here yet. Add what you have at home.';

  @override
  String get myIngredients => 'What I have';

  @override
  String get appliancesTitle => 'My appliances';

  @override
  String get cookingTimeTitle => 'Time I have';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get applianceStovetop => 'Stovetop';

  @override
  String get applianceOven => 'Oven';

  @override
  String get applianceMicrowave => 'Microwave';

  @override
  String get applianceAirFryer => 'Air fryer';

  @override
  String get applianceBlender => 'Blender';

  @override
  String get applianceKettle => 'Kettle';

  @override
  String get applianceToaster => 'Toaster';

  @override
  String get applianceRiceCooker => 'Rice cooker';

  @override
  String get tabCookNow => 'Cook now';

  @override
  String get tabAlmostThere => 'Almost there';

  @override
  String missingCount(int count) {
    return 'Missing $count';
  }

  @override
  String get noMatches =>
      'No dishes match yet. Add ingredients, appliances or more time.';

  @override
  String get ingredientsTitle => 'Ingredients';

  @override
  String get stepsTitle => 'Steps';

  @override
  String get missingBadge => 'Missing';

  @override
  String get addMissingToList => 'Add missing to shopping list';

  @override
  String get addedToList => 'Added to shopping list';

  @override
  String get startCooking => 'Start cooking';

  @override
  String stepOfTotal(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get nextStep => 'Next';

  @override
  String get previousStep => 'Back';

  @override
  String get finishCooking => 'Done';

  @override
  String get startTimer => 'Start timer';

  @override
  String get pauseTimer => 'Pause';

  @override
  String get navPantry => 'Kitchen';

  @override
  String get navSuggestions => 'Dishes';

  @override
  String get navShopping => 'Shopping';

  @override
  String get navPlan => 'Menu';

  @override
  String get navHome => 'Home';

  @override
  String get sortTooltip => 'Sort';

  @override
  String get sortBest => 'Best match';

  @override
  String get sortQuickest => 'Quickest first';

  @override
  String get sortCheapest => 'Cheapest to buy first';

  @override
  String get onbWelcomeTitle => 'Dinner for the whole week, on your budget';

  @override
  String get onbWelcomeBody =>
      'Pick a budget and we build the menu and the shopping list, priced at your nearest supermarket.';

  @override
  String get onbStart => 'Let\'s start';

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbBudgetTitle => 'What is your weekly food budget?';

  @override
  String get onbPeopleTitle => 'How many people do you cook for?';

  @override
  String get onbNext => 'Next';

  @override
  String get onbShopTitle => 'Where do you shop?';

  @override
  String get onbShopBody =>
      'Share your location once to price the week at the nearest supermarket. It never leaves your phone.';

  @override
  String get onbLocate => 'Use my location';

  @override
  String get onbLocated => 'Location saved';

  @override
  String get onbFinish => 'Build my week';

  @override
  String perServing(String amount) {
    return 'about $amount per serving';
  }

  @override
  String get homeWeekTitle => 'Your week';

  @override
  String get homeWeekBuildTitle => 'Plan your week in one tap';

  @override
  String get homeWeekBuildBody =>
      'A menu within your budget, with the shopping list.';

  @override
  String get homeWeekBuildButton => 'Build my week';

  @override
  String homeWeekCount(int count) {
    return '$count dinners planned';
  }

  @override
  String homeWeekSpent(String spent, String budget) {
    return '$spent of $budget';
  }

  @override
  String get tabAllDishes => 'All dishes';

  @override
  String get dishSearchHint => 'Search a dish or ingredient';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeGreetingNight => 'Good night';

  @override
  String get homeSubtitle => 'What are we cooking today?';

  @override
  String get homeFromPlan => 'From your weekly menu';

  @override
  String get homeCookNowHint => 'Ready to cook with what you have';

  @override
  String homeAlmostHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients to buy',
      one: '1 ingredient to buy',
    );
    return '$_temp0';
  }

  @override
  String get homeDetails => 'Details';

  @override
  String get homeLetsCook => 'Let\'s cook';

  @override
  String get homeEmptyTitle => 'Let\'s start with your kitchen';

  @override
  String get homeEmptyBody =>
      'Add what you have at home and we will suggest what to cook.';

  @override
  String get homeEmptyAction => 'My kitchen';

  @override
  String get homeActionPlan => 'Weekly menu';

  @override
  String get homeActionShopping => 'Shopping list';

  @override
  String get homeActionKitchen => 'My kitchen';

  @override
  String get homeActionStores => 'Stores near me';

  @override
  String get homeShelfCookNow => 'Cook now';

  @override
  String get homeShelfAlmost => 'Almost there';

  @override
  String get homeShelfMealPrep => 'Meal prep for the week';

  @override
  String get homeShelfChicken => 'Chicken';

  @override
  String get homeShelfBeef => 'Beef and meat';

  @override
  String get homeShelfFavorites => 'Your favorites';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get planTitle => 'Weekly menu';

  @override
  String get planIntro =>
      'Pick a supermarket, set a budget, and we build a week of meals that fits it.';

  @override
  String get planBuild => 'Build my week';

  @override
  String get planRebuild => 'Rebuild the week';

  @override
  String get planAddToList => 'Add to shopping list';

  @override
  String get planAdded => 'The week\'s ingredients were added to your list';

  @override
  String get planTotal => 'to buy this week';

  @override
  String get planTonight => 'Tonight';

  @override
  String get planCook => 'Cook';

  @override
  String get planSwap => 'Swap dish';

  @override
  String get planSkip => 'Skip this day';

  @override
  String get planUnskip => 'Bring this day back';

  @override
  String get planHide => 'Never suggest again';

  @override
  String get planEmptyDay => 'No dish fits the budget';

  @override
  String get planSkippedDay => 'Skipped';

  @override
  String get planSupermarket => 'Supermarket';

  @override
  String get planNoStore => 'Pick a location or area to price the week';

  @override
  String planItemsToBuy(int count) {
    return '$count items to buy';
  }

  @override
  String get planExclusions => 'Ingredients to avoid';

  @override
  String planExclusionsCount(int count) {
    return 'Ingredients to avoid ($count)';
  }

  @override
  String get planExclusionsHint => 'Search an ingredient';

  @override
  String get planExclusionsDone => 'Done';

  @override
  String get listCopy => 'Copy the list';

  @override
  String get listCopied => 'The list was copied';

  @override
  String get shoppingTitle => 'Shopping list';

  @override
  String get shoppingInputHint => 'Add an item';

  @override
  String get doneSection => 'In the cart';

  @override
  String get clearChecked => 'Clear checked';

  @override
  String get shoppingEmpty => 'Your list is empty.';

  @override
  String get timerDone => 'Time\'s up!';

  @override
  String get pricesTitle => 'Estimated prices';

  @override
  String get useMyLocation => 'Use my location to find the nearest branch';

  @override
  String get pickBranch => 'Choose a branch';

  @override
  String get estimateLabel => 'estimate';

  @override
  String partialTotal(int count) {
    return '$count items have no price';
  }

  @override
  String get noPriceData => 'No price data for your list';

  @override
  String tooFar(int km) {
    return 'No branch within $km km';
  }

  @override
  String distanceKm(String km) {
    return '$km km away';
  }

  @override
  String get navigate => 'Navigate';

  @override
  String staleWarning(String date) {
    return 'Prices may be out of date (last updated $date)';
  }

  @override
  String get osmAttribution => 'Map data from OpenStreetMap contributors';

  @override
  String get locationUnavailable =>
      'Location is not available, choose a branch yourself';

  @override
  String itemEstimate(String price) {
    return 'about $price';
  }

  @override
  String get pickerTitle => 'Choose ingredients';

  @override
  String get pickerSearchHint => 'Search ingredients';

  @override
  String get pickerDone => 'Done';

  @override
  String get pickerEmpty => 'No ingredients found';

  @override
  String get closeLabel => 'Close';

  @override
  String get categoryAll => 'All';

  @override
  String get catProduce => 'Fruit & veg';

  @override
  String get catDairy => 'Dairy & eggs';

  @override
  String get catMeat => 'Meat & fish';

  @override
  String get catGrains => 'Grains & legumes';

  @override
  String get catPantry => 'Pantry';

  @override
  String get catSpices => 'Spices';

  @override
  String get catSnacks => 'Nuts & drinks';

  @override
  String get mealAll => 'All meals';

  @override
  String get mealBreakfast => 'Breakfast';

  @override
  String get mealLunch => 'Lunch';

  @override
  String get mealDinner => 'Dinner';

  @override
  String get mealSnack => 'Snack';

  @override
  String get mealDessert => 'Dessert';

  @override
  String get diffEasy => 'Easy';

  @override
  String get diffMedium => 'Medium';

  @override
  String servingsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String photoCredit(String author, String license) {
    return 'Photo: $author, $license';
  }

  @override
  String get creditsTitle => 'Photo credits';

  @override
  String get creditsIntro =>
      'Recipe photos come from Wikimedia Commons under free licenses. Tap a photo to open its page.';

  @override
  String get creditsEmpty => 'No photo credits yet.';

  @override
  String get unitUnit => 'pcs';

  @override
  String get unitG => 'g';

  @override
  String get unitKg => 'kg';

  @override
  String get unitMl => 'ml';

  @override
  String get unitL => 'l';

  @override
  String unitTbsp(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tbsp',
      one: 'tbsp',
    );
    return '$_temp0';
  }

  @override
  String unitTsp(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tsp',
      one: 'tsp',
    );
    return '$_temp0';
  }

  @override
  String unitCup(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'cups',
      one: 'cup',
    );
    return '$_temp0';
  }

  @override
  String unitClove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'cloves',
      one: 'clove',
    );
    return '$_temp0';
  }

  @override
  String unitBunch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bunches',
      one: 'bunch',
    );
    return '$_temp0';
  }

  @override
  String unitCan(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'cans',
      one: 'can',
    );
    return '$_temp0';
  }

  @override
  String unitPack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'packs',
      one: 'pack',
    );
    return '$_temp0';
  }

  @override
  String unitSlice(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'slices',
      one: 'slice',
    );
    return '$_temp0';
  }

  @override
  String get unitPinch => 'pinch';

  @override
  String get recipeMissingTitle => 'Missing';

  @override
  String get optionalLabel => 'optional';

  @override
  String get chooseArea => 'Or choose an area by city or street';

  @override
  String get areaSearchHint => 'City, street or branch name';

  @override
  String get areaNoResults => 'No branch found there';

  @override
  String usingArea(String label) {
    return 'Area: $label';
  }

  @override
  String get edNew => 'New recipe';

  @override
  String get edEdit => 'Edit recipe';

  @override
  String get edName => 'Recipe name';

  @override
  String get edMinutes => 'Minutes';

  @override
  String get edServings => 'Servings';

  @override
  String get edIngredients => 'Ingredients';

  @override
  String get edAddIngredient => 'Search and add an ingredient';

  @override
  String get edQuantity => 'Qty';

  @override
  String get edUnit => 'Unit';

  @override
  String get edNoUnit => 'No unit';

  @override
  String get edSteps => 'Steps';

  @override
  String get edAddStep => 'Add a step';

  @override
  String get edStepHint => 'Describe the step';

  @override
  String get edPhotoGallery => 'From gallery';

  @override
  String get edPhotoCamera => 'Take a photo';

  @override
  String get edPhotoRemove => 'Remove photo';

  @override
  String get edSave => 'Save recipe';

  @override
  String get edNeedTitle => 'Give the recipe a name';

  @override
  String get edNeedIngredient => 'Add at least one ingredient';

  @override
  String get edNeedStep => 'Add at least one step';

  @override
  String get edDelete => 'Delete recipe';

  @override
  String get edDeleteConfirm => 'Delete this recipe for good?';

  @override
  String get myRecipe => 'My recipe';

  @override
  String get edSaved => 'Recipe saved';

  @override
  String get sendToTasks => 'Send to ROCIs Tasks';

  @override
  String get tasksNotInstalled => 'ROCIs Tasks is not installed';

  @override
  String get aiImportTitle => 'Import a recipe with AI';

  @override
  String get aiImportHint => 'Paste a recipe here, or add a photo of one';

  @override
  String get aiAnalyze => 'Read the recipe';

  @override
  String get aiPhotoAttached => 'Photo added';

  @override
  String get aiOnDeviceNote =>
      'The AI runs on your phone. Your text and photos never leave it.';

  @override
  String get aiDownloadTitle => 'Download the AI model?';

  @override
  String aiDownloadBody(String size) {
    return 'The AI model runs on your phone and needs a one-time download of about $size GB. Wi-Fi is recommended.';
  }

  @override
  String get aiDownload => 'Download';

  @override
  String get aiDownloading => 'Downloading the AI model';

  @override
  String get aiFailed =>
      'Could not read that. Try clearer text or a sharper photo.';

  @override
  String get aiScanTitle => 'Find ingredients in a photo';

  @override
  String get aiFoundTitle => 'Found these. Untick anything wrong.';

  @override
  String get aiFoundAdd => 'Add to my kitchen';

  @override
  String get aiNothingFound => 'No ingredients recognised in that photo';

  @override
  String get aiImportButton => 'Import with AI';

  @override
  String get aiScanButton => 'Scan a photo';

  @override
  String get proteinAll => 'Any protein';

  @override
  String get proteinChicken => 'Chicken';

  @override
  String get proteinBeef => 'Beef and meat';

  @override
  String get proteinFish => 'Fish';

  @override
  String get proteinVegetarian => 'No meat';

  @override
  String get mealPrepChip => 'Meal prep';

  @override
  String get mealPrepLabel => 'Meal prep';

  @override
  String get favoritesChip => 'Favorites';

  @override
  String get menuTooltip => 'More';

  @override
  String get menuUpdateRecipes => 'Check for new recipes';

  @override
  String get updateRecipesUpdated => 'Recipes updated to the newest list';

  @override
  String get updateRecipesUpToDate => 'You already have the newest recipes';

  @override
  String get updateRecipesFailed =>
      'Could not update the recipes. Check your connection and try again.';

  @override
  String get budgetTitle => 'Weekly budget';

  @override
  String get budgetSet => 'Set a weekly budget';

  @override
  String get budgetEdit => 'Change budget';

  @override
  String get budgetFieldLabel => 'Weekly food budget (NIS)';

  @override
  String get budgetSave => 'Save';

  @override
  String get budgetClear => 'No budget';

  @override
  String budgetUsed(String spent, String budget) {
    return '$spent of $budget';
  }

  @override
  String budgetLeft(String amount) {
    return '$amount left';
  }

  @override
  String budgetOver(String amount) {
    return '$amount over budget';
  }

  @override
  String get budgetChip => 'Within budget';

  @override
  String buyCost(String amount) {
    return 'about $amount to buy';
  }

  @override
  String get storesTitle => 'Stores near me';

  @override
  String get storesTooltip => 'Find stores';

  @override
  String get storesCheapest => 'Cheapest for your list';

  @override
  String get storesNoBranch => 'No branch found nearby';

  @override
  String get storesNeedLocation =>
      'Share your location or choose an area to see the nearest stores';

  @override
  String get linkImportButton => 'Import from a link';

  @override
  String get linkImportTitle => 'Paste a recipe link';

  @override
  String get linkImportAction => 'Import';

  @override
  String get linkImportNoRecipe =>
      'No recipe found on that page. Try another link.';

  @override
  String get linkImportFailed =>
      'Could not open that page. Check the link and your connection.';

  @override
  String get favoriteAdd => 'Add to favorites';

  @override
  String get favoriteRemove => 'Remove from favorites';

  @override
  String get servingsLess => 'Fewer servings';

  @override
  String get servingsMore => 'More servings';

  @override
  String get aiInventTooltip => 'Invent a dish from what I have';

  @override
  String get aiNeedIngredients => 'Add some ingredients to your kitchen first';

  @override
  String get aiInventing => 'Thinking up a dish...';

  @override
  String get aiDraftNote => 'AI draft: check it before cooking';

  @override
  String aiErrorDetail(String detail) {
    return 'Details: $detail';
  }

  @override
  String get aiLoadingModel =>
      'Loading the AI. The first time can take about a minute.';

  @override
  String get aiTimedOut =>
      'The AI took too long. Close other apps and try again.';

  @override
  String get shareImportTitle => 'Saving a shared recipe';

  @override
  String get shareImportReadingPage => 'Opening the page...';

  @override
  String get shareImportReadingAi => 'Reading the recipe from the post...';

  @override
  String get shareImportNoRecipe =>
      'Instagram and TikTok often keep the caption from other apps. In the post, long-press the caption, copy it, and paste it here.';

  @override
  String get shareImportShared => 'What was shared';

  @override
  String get shareImportManual => 'Write it myself';

  @override
  String get navBox => 'Recipes';

  @override
  String get boxTitle => 'My recipes';

  @override
  String get boxWhatToCook => 'What can I cook?';

  @override
  String get boxSearch => 'Search my recipes';

  @override
  String get boxAll => 'All';

  @override
  String get boxNewCollection => 'New collection';

  @override
  String get boxCollectionHint => 'For example: Weeknight dinners';

  @override
  String get boxCreate => 'Create';

  @override
  String get boxEmpty =>
      'Your recipe box is empty. Save a recipe with the heart, share a post or page to the app, or add your own.';

  @override
  String get boxNoMatch => 'No recipes here yet.';

  @override
  String get boxAdd => 'Add recipe';

  @override
  String boxDeleteCollection(String name) {
    return 'Delete the collection \"$name\"? The recipes stay saved.';
  }

  @override
  String boxMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get boxCollections => 'Collections';

  @override
  String recipeSource(String site) {
    return 'Original: $site';
  }

  @override
  String get shareImportPasteHint => 'Paste the recipe or caption here';

  @override
  String get shareImportPasteClipboard => 'Paste';

  @override
  String get shareImportPasteAction => 'Read the recipe';

  @override
  String get importNotTranslated =>
      'Some of the text couldn\'t be translated and is still in the original language. You can edit it.';

  @override
  String get refreshMyLocation => 'Update to my current location';

  @override
  String get locationRefreshFailed =>
      'Could not read your current location, still using the previous one';

  @override
  String planTotalPartial(int count) {
    return 'to buy this week, not counting $count items with no price';
  }

  @override
  String planTotalUnknown(int count) {
    return 'Price unknown: none of the $count items to buy has a price at this supermarket';
  }
}
