import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_he.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('he'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'ROCIs Recipes'**
  String get appName;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark (Slate)'**
  String get darkTheme;

  /// No description provided for @amoledTheme.
  ///
  /// In en, this message translates to:
  /// **'AMOLED (Pure Black)'**
  String get amoledTheme;

  /// No description provided for @glassmorphism.
  ///
  /// In en, this message translates to:
  /// **'Glassmorphism'**
  String get glassmorphism;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @offlineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode Active'**
  String get offlineMode;

  /// No description provided for @pantryTitle.
  ///
  /// In en, this message translates to:
  /// **'My kitchen'**
  String get pantryTitle;

  /// No description provided for @pantryInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type an ingredient'**
  String get pantryInputHint;

  /// No description provided for @addIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addIngredient;

  /// No description provided for @pickFromList.
  ///
  /// In en, this message translates to:
  /// **'Pick from list'**
  String get pickFromList;

  /// No description provided for @pantryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet. Add what you have at home.'**
  String get pantryEmpty;

  /// No description provided for @myIngredients.
  ///
  /// In en, this message translates to:
  /// **'What I have'**
  String get myIngredients;

  /// No description provided for @appliancesTitle.
  ///
  /// In en, this message translates to:
  /// **'My appliances'**
  String get appliancesTitle;

  /// No description provided for @cookingTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Time I have'**
  String get cookingTimeTitle;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesShort(int count);

  /// No description provided for @applianceStovetop.
  ///
  /// In en, this message translates to:
  /// **'Stovetop'**
  String get applianceStovetop;

  /// No description provided for @applianceOven.
  ///
  /// In en, this message translates to:
  /// **'Oven'**
  String get applianceOven;

  /// No description provided for @applianceMicrowave.
  ///
  /// In en, this message translates to:
  /// **'Microwave'**
  String get applianceMicrowave;

  /// No description provided for @applianceAirFryer.
  ///
  /// In en, this message translates to:
  /// **'Air fryer'**
  String get applianceAirFryer;

  /// No description provided for @applianceBlender.
  ///
  /// In en, this message translates to:
  /// **'Blender'**
  String get applianceBlender;

  /// No description provided for @applianceKettle.
  ///
  /// In en, this message translates to:
  /// **'Kettle'**
  String get applianceKettle;

  /// No description provided for @applianceToaster.
  ///
  /// In en, this message translates to:
  /// **'Toaster'**
  String get applianceToaster;

  /// No description provided for @applianceRiceCooker.
  ///
  /// In en, this message translates to:
  /// **'Rice cooker'**
  String get applianceRiceCooker;

  /// No description provided for @tabCookNow.
  ///
  /// In en, this message translates to:
  /// **'Cook now'**
  String get tabCookNow;

  /// No description provided for @tabAlmostThere.
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get tabAlmostThere;

  /// No description provided for @missingCount.
  ///
  /// In en, this message translates to:
  /// **'Missing {count}'**
  String missingCount(int count);

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No dishes match yet. Add ingredients, appliances or more time.'**
  String get noMatches;

  /// No description provided for @ingredientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredientsTitle;

  /// No description provided for @stepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get stepsTitle;

  /// No description provided for @missingBadge.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get missingBadge;

  /// No description provided for @addMissingToList.
  ///
  /// In en, this message translates to:
  /// **'Add missing to shopping list'**
  String get addMissingToList;

  /// No description provided for @addedToList.
  ///
  /// In en, this message translates to:
  /// **'Added to shopping list'**
  String get addedToList;

  /// No description provided for @startCooking.
  ///
  /// In en, this message translates to:
  /// **'Start cooking'**
  String get startCooking;

  /// No description provided for @stepOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOfTotal(int current, int total);

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStep;

  /// No description provided for @previousStep.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get previousStep;

  /// No description provided for @finishCooking.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get finishCooking;

  /// No description provided for @startTimer.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get startTimer;

  /// No description provided for @pauseTimer.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseTimer;

  /// No description provided for @navPantry.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get navPantry;

  /// No description provided for @navSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Dishes'**
  String get navSuggestions;

  /// No description provided for @navShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get navShopping;

  /// No description provided for @navPlan.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get navPlan;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @sortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sortTooltip;

  /// No description provided for @sortBest.
  ///
  /// In en, this message translates to:
  /// **'Best match'**
  String get sortBest;

  /// No description provided for @sortQuickest.
  ///
  /// In en, this message translates to:
  /// **'Quickest first'**
  String get sortQuickest;

  /// No description provided for @sortCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest to buy first'**
  String get sortCheapest;

  /// No description provided for @onbWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Dinner for the whole week, on your budget'**
  String get onbWelcomeTitle;

  /// No description provided for @onbWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a budget and we build the menu and the shopping list, priced at your nearest supermarket.'**
  String get onbWelcomeBody;

  /// No description provided for @onbStart.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start'**
  String get onbStart;

  /// No description provided for @onbSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// No description provided for @onbBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your weekly food budget?'**
  String get onbBudgetTitle;

  /// No description provided for @onbPeopleTitle.
  ///
  /// In en, this message translates to:
  /// **'How many people do you cook for?'**
  String get onbPeopleTitle;

  /// No description provided for @onbNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onbNext;

  /// No description provided for @onbShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you shop?'**
  String get onbShopTitle;

  /// No description provided for @onbShopBody.
  ///
  /// In en, this message translates to:
  /// **'Share your location once to price the week at the nearest supermarket. It never leaves your phone.'**
  String get onbShopBody;

  /// No description provided for @onbLocate.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get onbLocate;

  /// No description provided for @onbLocated.
  ///
  /// In en, this message translates to:
  /// **'Location saved'**
  String get onbLocated;

  /// No description provided for @onbFinish.
  ///
  /// In en, this message translates to:
  /// **'Build my week'**
  String get onbFinish;

  /// No description provided for @perServing.
  ///
  /// In en, this message translates to:
  /// **'about {amount} per serving'**
  String perServing(String amount);

  /// No description provided for @homeWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'Your week'**
  String get homeWeekTitle;

  /// No description provided for @homeWeekBuildTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your week in one tap'**
  String get homeWeekBuildTitle;

  /// No description provided for @homeWeekBuildBody.
  ///
  /// In en, this message translates to:
  /// **'A menu within your budget, with the shopping list.'**
  String get homeWeekBuildBody;

  /// No description provided for @homeWeekBuildButton.
  ///
  /// In en, this message translates to:
  /// **'Build my week'**
  String get homeWeekBuildButton;

  /// No description provided for @homeWeekCount.
  ///
  /// In en, this message translates to:
  /// **'{count} dinners planned'**
  String homeWeekCount(int count);

  /// No description provided for @homeWeekSpent.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {budget}'**
  String homeWeekSpent(String spent, String budget);

  /// No description provided for @tabAllDishes.
  ///
  /// In en, this message translates to:
  /// **'All dishes'**
  String get tabAllDishes;

  /// No description provided for @dishSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a dish or ingredient'**
  String get dishSearchHint;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingNight.
  ///
  /// In en, this message translates to:
  /// **'Good night'**
  String get homeGreetingNight;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What are we cooking today?'**
  String get homeSubtitle;

  /// No description provided for @homeFromPlan.
  ///
  /// In en, this message translates to:
  /// **'From your weekly menu'**
  String get homeFromPlan;

  /// No description provided for @homeCookNowHint.
  ///
  /// In en, this message translates to:
  /// **'Ready to cook with what you have'**
  String get homeCookNowHint;

  /// No description provided for @homeAlmostHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ingredient to buy} other{{count} ingredients to buy}}'**
  String homeAlmostHint(int count);

  /// No description provided for @homeDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get homeDetails;

  /// No description provided for @homeLetsCook.
  ///
  /// In en, this message translates to:
  /// **'Let\'s cook'**
  String get homeLetsCook;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start with your kitchen'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add what you have at home and we will suggest what to cook.'**
  String get homeEmptyBody;

  /// No description provided for @homeEmptyAction.
  ///
  /// In en, this message translates to:
  /// **'My kitchen'**
  String get homeEmptyAction;

  /// No description provided for @homeActionPlan.
  ///
  /// In en, this message translates to:
  /// **'Weekly menu'**
  String get homeActionPlan;

  /// No description provided for @homeActionShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping list'**
  String get homeActionShopping;

  /// No description provided for @homeActionKitchen.
  ///
  /// In en, this message translates to:
  /// **'My kitchen'**
  String get homeActionKitchen;

  /// No description provided for @homeActionStores.
  ///
  /// In en, this message translates to:
  /// **'Stores near me'**
  String get homeActionStores;

  /// No description provided for @homeShelfCookNow.
  ///
  /// In en, this message translates to:
  /// **'Cook now'**
  String get homeShelfCookNow;

  /// No description provided for @homeShelfAlmost.
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get homeShelfAlmost;

  /// No description provided for @homeShelfMealPrep.
  ///
  /// In en, this message translates to:
  /// **'Meal prep for the week'**
  String get homeShelfMealPrep;

  /// No description provided for @homeShelfChicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get homeShelfChicken;

  /// No description provided for @homeShelfBeef.
  ///
  /// In en, this message translates to:
  /// **'Beef and meat'**
  String get homeShelfBeef;

  /// No description provided for @homeShelfFavorites.
  ///
  /// In en, this message translates to:
  /// **'Your favorites'**
  String get homeShelfFavorites;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @planTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly menu'**
  String get planTitle;

  /// No description provided for @planIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick a supermarket, set a budget, and we build a week of meals that fits it.'**
  String get planIntro;

  /// No description provided for @planBuild.
  ///
  /// In en, this message translates to:
  /// **'Build my week'**
  String get planBuild;

  /// No description provided for @planRebuild.
  ///
  /// In en, this message translates to:
  /// **'Rebuild the week'**
  String get planRebuild;

  /// No description provided for @planAddToList.
  ///
  /// In en, this message translates to:
  /// **'Add to shopping list'**
  String get planAddToList;

  /// No description provided for @planAdded.
  ///
  /// In en, this message translates to:
  /// **'The week\'s ingredients were added to your list'**
  String get planAdded;

  /// No description provided for @planTotal.
  ///
  /// In en, this message translates to:
  /// **'to buy this week'**
  String get planTotal;

  /// No description provided for @planTonight.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get planTonight;

  /// No description provided for @planCook.
  ///
  /// In en, this message translates to:
  /// **'Cook'**
  String get planCook;

  /// No description provided for @planSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap dish'**
  String get planSwap;

  /// No description provided for @planSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this day'**
  String get planSkip;

  /// No description provided for @planUnskip.
  ///
  /// In en, this message translates to:
  /// **'Bring this day back'**
  String get planUnskip;

  /// No description provided for @planHide.
  ///
  /// In en, this message translates to:
  /// **'Never suggest again'**
  String get planHide;

  /// No description provided for @planEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'No dish fits the budget'**
  String get planEmptyDay;

  /// No description provided for @planSkippedDay.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get planSkippedDay;

  /// No description provided for @planSupermarket.
  ///
  /// In en, this message translates to:
  /// **'Supermarket'**
  String get planSupermarket;

  /// No description provided for @planNoStore.
  ///
  /// In en, this message translates to:
  /// **'Pick a location or area to price the week'**
  String get planNoStore;

  /// No description provided for @planItemsToBuy.
  ///
  /// In en, this message translates to:
  /// **'{count} items to buy'**
  String planItemsToBuy(int count);

  /// No description provided for @planExclusions.
  ///
  /// In en, this message translates to:
  /// **'Ingredients to avoid'**
  String get planExclusions;

  /// No description provided for @planExclusionsCount.
  ///
  /// In en, this message translates to:
  /// **'Ingredients to avoid ({count})'**
  String planExclusionsCount(int count);

  /// No description provided for @planExclusionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search an ingredient'**
  String get planExclusionsHint;

  /// No description provided for @planExclusionsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get planExclusionsDone;

  /// No description provided for @listCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy the list'**
  String get listCopy;

  /// No description provided for @listCopied.
  ///
  /// In en, this message translates to:
  /// **'The list was copied'**
  String get listCopied;

  /// No description provided for @shoppingTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping list'**
  String get shoppingTitle;

  /// No description provided for @shoppingInputHint.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get shoppingInputHint;

  /// No description provided for @doneSection.
  ///
  /// In en, this message translates to:
  /// **'In the cart'**
  String get doneSection;

  /// No description provided for @clearChecked.
  ///
  /// In en, this message translates to:
  /// **'Clear checked'**
  String get clearChecked;

  /// No description provided for @shoppingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your list is empty.'**
  String get shoppingEmpty;

  /// No description provided for @timerDone.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up!'**
  String get timerDone;

  /// No description provided for @pricesTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated prices'**
  String get pricesTitle;

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location to find the nearest branch'**
  String get useMyLocation;

  /// No description provided for @pickBranch.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch'**
  String get pickBranch;

  /// No description provided for @estimateLabel.
  ///
  /// In en, this message translates to:
  /// **'estimate'**
  String get estimateLabel;

  /// No description provided for @partialTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} items have no price'**
  String partialTotal(int count);

  /// No description provided for @noPriceData.
  ///
  /// In en, this message translates to:
  /// **'No price data for your list'**
  String get noPriceData;

  /// No description provided for @tooFar.
  ///
  /// In en, this message translates to:
  /// **'No branch within {km} km'**
  String tooFar(int km);

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String distanceKm(String km);

  /// No description provided for @navigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get navigate;

  /// No description provided for @staleWarning.
  ///
  /// In en, this message translates to:
  /// **'Prices may be out of date (last updated {date})'**
  String staleWarning(String date);

  /// No description provided for @osmAttribution.
  ///
  /// In en, this message translates to:
  /// **'Map data from OpenStreetMap contributors'**
  String get osmAttribution;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location is not available, choose a branch yourself'**
  String get locationUnavailable;

  /// No description provided for @itemEstimate.
  ///
  /// In en, this message translates to:
  /// **'about {price}'**
  String itemEstimate(String price);

  /// No description provided for @pickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose ingredients'**
  String get pickerTitle;

  /// No description provided for @pickerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search ingredients'**
  String get pickerSearchHint;

  /// No description provided for @pickerDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get pickerDone;

  /// No description provided for @pickerEmpty.
  ///
  /// In en, this message translates to:
  /// **'No ingredients found'**
  String get pickerEmpty;

  /// No description provided for @closeLabel.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeLabel;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @catProduce.
  ///
  /// In en, this message translates to:
  /// **'Fruit & veg'**
  String get catProduce;

  /// No description provided for @catDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy & eggs'**
  String get catDairy;

  /// No description provided for @catMeat.
  ///
  /// In en, this message translates to:
  /// **'Meat & fish'**
  String get catMeat;

  /// No description provided for @catGrains.
  ///
  /// In en, this message translates to:
  /// **'Grains & legumes'**
  String get catGrains;

  /// No description provided for @catPantry.
  ///
  /// In en, this message translates to:
  /// **'Pantry'**
  String get catPantry;

  /// No description provided for @catSpices.
  ///
  /// In en, this message translates to:
  /// **'Spices'**
  String get catSpices;

  /// No description provided for @catSnacks.
  ///
  /// In en, this message translates to:
  /// **'Nuts & drinks'**
  String get catSnacks;

  /// No description provided for @mealAll.
  ///
  /// In en, this message translates to:
  /// **'All meals'**
  String get mealAll;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @mealSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mealSnack;

  /// No description provided for @mealDessert.
  ///
  /// In en, this message translates to:
  /// **'Dessert'**
  String get mealDessert;

  /// No description provided for @diffEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get diffEasy;

  /// No description provided for @diffMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get diffMedium;

  /// No description provided for @servingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 serving} other{{count} servings}}'**
  String servingsCount(num count);

  /// No description provided for @photoCredit.
  ///
  /// In en, this message translates to:
  /// **'Photo: {author}, {license}'**
  String photoCredit(String author, String license);

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo credits'**
  String get creditsTitle;

  /// No description provided for @creditsIntro.
  ///
  /// In en, this message translates to:
  /// **'Recipe photos come from Wikimedia Commons under free licenses. Tap a photo to open its page.'**
  String get creditsIntro;

  /// No description provided for @creditsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No photo credits yet.'**
  String get creditsEmpty;

  /// No description provided for @unitUnit.
  ///
  /// In en, this message translates to:
  /// **'pcs'**
  String get unitUnit;

  /// No description provided for @unitG.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get unitG;

  /// No description provided for @unitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get unitKg;

  /// No description provided for @unitMl.
  ///
  /// In en, this message translates to:
  /// **'ml'**
  String get unitMl;

  /// No description provided for @unitL.
  ///
  /// In en, this message translates to:
  /// **'l'**
  String get unitL;

  /// No description provided for @unitTbsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tbsp} other{tbsp}}'**
  String unitTbsp(num count);

  /// No description provided for @unitTsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tsp} other{tsp}}'**
  String unitTsp(num count);

  /// No description provided for @unitCup.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{cup} other{cups}}'**
  String unitCup(num count);

  /// No description provided for @unitClove.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{clove} other{cloves}}'**
  String unitClove(num count);

  /// No description provided for @unitBunch.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{bunch} other{bunches}}'**
  String unitBunch(num count);

  /// No description provided for @unitCan.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{can} other{cans}}'**
  String unitCan(num count);

  /// No description provided for @unitPack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{pack} other{packs}}'**
  String unitPack(num count);

  /// No description provided for @unitSlice.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{slice} other{slices}}'**
  String unitSlice(num count);

  /// No description provided for @unitPinch.
  ///
  /// In en, this message translates to:
  /// **'pinch'**
  String get unitPinch;

  /// No description provided for @recipeMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get recipeMissingTitle;

  /// No description provided for @optionalLabel.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get optionalLabel;

  /// No description provided for @chooseArea.
  ///
  /// In en, this message translates to:
  /// **'Or choose an area by city or street'**
  String get chooseArea;

  /// No description provided for @areaSearchHint.
  ///
  /// In en, this message translates to:
  /// **'City, street or branch name'**
  String get areaSearchHint;

  /// No description provided for @areaNoResults.
  ///
  /// In en, this message translates to:
  /// **'No branch found there'**
  String get areaNoResults;

  /// No description provided for @usingArea.
  ///
  /// In en, this message translates to:
  /// **'Area: {label}'**
  String usingArea(String label);

  /// No description provided for @edNew.
  ///
  /// In en, this message translates to:
  /// **'New recipe'**
  String get edNew;

  /// No description provided for @edEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit recipe'**
  String get edEdit;

  /// No description provided for @edName.
  ///
  /// In en, this message translates to:
  /// **'Recipe name'**
  String get edName;

  /// No description provided for @edMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get edMinutes;

  /// No description provided for @edServings.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get edServings;

  /// No description provided for @edIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get edIngredients;

  /// No description provided for @edAddIngredient.
  ///
  /// In en, this message translates to:
  /// **'Search and add an ingredient'**
  String get edAddIngredient;

  /// No description provided for @edQuantity.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get edQuantity;

  /// No description provided for @edUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get edUnit;

  /// No description provided for @edNoUnit.
  ///
  /// In en, this message translates to:
  /// **'No unit'**
  String get edNoUnit;

  /// No description provided for @edSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get edSteps;

  /// No description provided for @edAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add a step'**
  String get edAddStep;

  /// No description provided for @edStepHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the step'**
  String get edStepHint;

  /// No description provided for @edPhotoGallery.
  ///
  /// In en, this message translates to:
  /// **'From gallery'**
  String get edPhotoGallery;

  /// No description provided for @edPhotoCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get edPhotoCamera;

  /// No description provided for @edPhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get edPhotoRemove;

  /// No description provided for @edSave.
  ///
  /// In en, this message translates to:
  /// **'Save recipe'**
  String get edSave;

  /// No description provided for @edNeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Give the recipe a name'**
  String get edNeedTitle;

  /// No description provided for @edNeedIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add at least one ingredient'**
  String get edNeedIngredient;

  /// No description provided for @edNeedStep.
  ///
  /// In en, this message translates to:
  /// **'Add at least one step'**
  String get edNeedStep;

  /// No description provided for @edDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete recipe'**
  String get edDelete;

  /// No description provided for @edDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this recipe for good?'**
  String get edDeleteConfirm;

  /// No description provided for @myRecipe.
  ///
  /// In en, this message translates to:
  /// **'My recipe'**
  String get myRecipe;

  /// No description provided for @edSaved.
  ///
  /// In en, this message translates to:
  /// **'Recipe saved'**
  String get edSaved;

  /// No description provided for @sendToTasks.
  ///
  /// In en, this message translates to:
  /// **'Send to ROCIs Tasks'**
  String get sendToTasks;

  /// No description provided for @tasksNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'ROCIs Tasks is not installed'**
  String get tasksNotInstalled;

  /// No description provided for @aiImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import a recipe with AI'**
  String get aiImportTitle;

  /// No description provided for @aiImportHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a recipe here, or add a photo of one'**
  String get aiImportHint;

  /// No description provided for @aiAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Read the recipe'**
  String get aiAnalyze;

  /// No description provided for @aiPhotoAttached.
  ///
  /// In en, this message translates to:
  /// **'Photo added'**
  String get aiPhotoAttached;

  /// No description provided for @aiOnDeviceNote.
  ///
  /// In en, this message translates to:
  /// **'The AI runs on your phone. Your text and photos never leave it.'**
  String get aiOnDeviceNote;

  /// No description provided for @aiDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download the AI model?'**
  String get aiDownloadTitle;

  /// No description provided for @aiDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'The AI model runs on your phone and needs a one-time download of about {size} GB. Wi-Fi is recommended.'**
  String aiDownloadBody(String size);

  /// No description provided for @aiDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get aiDownload;

  /// No description provided for @aiDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading the AI model'**
  String get aiDownloading;

  /// No description provided for @aiFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read that. Try clearer text or a sharper photo.'**
  String get aiFailed;

  /// No description provided for @aiScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Find ingredients in a photo'**
  String get aiScanTitle;

  /// No description provided for @aiFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Found these. Untick anything wrong.'**
  String get aiFoundTitle;

  /// No description provided for @aiFoundAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to my kitchen'**
  String get aiFoundAdd;

  /// No description provided for @aiNothingFound.
  ///
  /// In en, this message translates to:
  /// **'No ingredients recognised in that photo'**
  String get aiNothingFound;

  /// No description provided for @aiImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import with AI'**
  String get aiImportButton;

  /// No description provided for @aiScanButton.
  ///
  /// In en, this message translates to:
  /// **'Scan a photo'**
  String get aiScanButton;

  /// No description provided for @proteinAll.
  ///
  /// In en, this message translates to:
  /// **'Any protein'**
  String get proteinAll;

  /// No description provided for @proteinChicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get proteinChicken;

  /// No description provided for @proteinBeef.
  ///
  /// In en, this message translates to:
  /// **'Beef and meat'**
  String get proteinBeef;

  /// No description provided for @proteinFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get proteinFish;

  /// No description provided for @proteinVegetarian.
  ///
  /// In en, this message translates to:
  /// **'No meat'**
  String get proteinVegetarian;

  /// No description provided for @mealPrepChip.
  ///
  /// In en, this message translates to:
  /// **'Meal prep'**
  String get mealPrepChip;

  /// No description provided for @mealPrepLabel.
  ///
  /// In en, this message translates to:
  /// **'Meal prep'**
  String get mealPrepLabel;

  /// No description provided for @favoritesChip.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesChip;

  /// No description provided for @menuTooltip.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get menuTooltip;

  /// No description provided for @menuUpdateRecipes.
  ///
  /// In en, this message translates to:
  /// **'Check for new recipes'**
  String get menuUpdateRecipes;

  /// No description provided for @updateRecipesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recipes updated to the newest list'**
  String get updateRecipesUpdated;

  /// No description provided for @updateRecipesUpToDate.
  ///
  /// In en, this message translates to:
  /// **'You already have the newest recipes'**
  String get updateRecipesUpToDate;

  /// No description provided for @updateRecipesFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the recipes. Check your connection and try again.'**
  String get updateRecipesFailed;

  /// No description provided for @budgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly budget'**
  String get budgetTitle;

  /// No description provided for @budgetSet.
  ///
  /// In en, this message translates to:
  /// **'Set a weekly budget'**
  String get budgetSet;

  /// No description provided for @budgetEdit.
  ///
  /// In en, this message translates to:
  /// **'Change budget'**
  String get budgetEdit;

  /// No description provided for @budgetFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekly food budget (NIS)'**
  String get budgetFieldLabel;

  /// No description provided for @budgetSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get budgetSave;

  /// No description provided for @budgetClear.
  ///
  /// In en, this message translates to:
  /// **'No budget'**
  String get budgetClear;

  /// No description provided for @budgetUsed.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {budget}'**
  String budgetUsed(String spent, String budget);

  /// No description provided for @budgetLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String budgetLeft(String amount);

  /// No description provided for @budgetOver.
  ///
  /// In en, this message translates to:
  /// **'{amount} over budget'**
  String budgetOver(String amount);

  /// No description provided for @budgetChip.
  ///
  /// In en, this message translates to:
  /// **'Within budget'**
  String get budgetChip;

  /// No description provided for @buyCost.
  ///
  /// In en, this message translates to:
  /// **'about {amount} to buy'**
  String buyCost(String amount);

  /// No description provided for @storesTitle.
  ///
  /// In en, this message translates to:
  /// **'Stores near me'**
  String get storesTitle;

  /// No description provided for @storesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Find stores'**
  String get storesTooltip;

  /// No description provided for @storesCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest for your list'**
  String get storesCheapest;

  /// No description provided for @storesNoBranch.
  ///
  /// In en, this message translates to:
  /// **'No branch found nearby'**
  String get storesNoBranch;

  /// No description provided for @storesNeedLocation.
  ///
  /// In en, this message translates to:
  /// **'Share your location or choose an area to see the nearest stores'**
  String get storesNeedLocation;

  /// No description provided for @linkImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import from a link'**
  String get linkImportButton;

  /// No description provided for @linkImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Paste a recipe link'**
  String get linkImportTitle;

  /// No description provided for @linkImportAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get linkImportAction;

  /// No description provided for @linkImportNoRecipe.
  ///
  /// In en, this message translates to:
  /// **'No recipe found on that page. Try another link.'**
  String get linkImportNoRecipe;

  /// No description provided for @linkImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open that page. Check the link and your connection.'**
  String get linkImportFailed;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get favoriteRemove;

  /// No description provided for @servingsLess.
  ///
  /// In en, this message translates to:
  /// **'Fewer servings'**
  String get servingsLess;

  /// No description provided for @servingsMore.
  ///
  /// In en, this message translates to:
  /// **'More servings'**
  String get servingsMore;

  /// No description provided for @aiInventTooltip.
  ///
  /// In en, this message translates to:
  /// **'Invent a dish from what I have'**
  String get aiInventTooltip;

  /// No description provided for @aiNeedIngredients.
  ///
  /// In en, this message translates to:
  /// **'Add some ingredients to your kitchen first'**
  String get aiNeedIngredients;

  /// No description provided for @aiInventing.
  ///
  /// In en, this message translates to:
  /// **'Thinking up a dish...'**
  String get aiInventing;

  /// No description provided for @aiDraftNote.
  ///
  /// In en, this message translates to:
  /// **'AI draft: check it before cooking'**
  String get aiDraftNote;

  /// No description provided for @aiErrorDetail.
  ///
  /// In en, this message translates to:
  /// **'Details: {detail}'**
  String aiErrorDetail(String detail);

  /// No description provided for @aiLoadingModel.
  ///
  /// In en, this message translates to:
  /// **'Loading the AI. The first time can take about a minute.'**
  String get aiLoadingModel;

  /// No description provided for @aiTimedOut.
  ///
  /// In en, this message translates to:
  /// **'The AI took too long. Close other apps and try again.'**
  String get aiTimedOut;

  /// No description provided for @shareImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Saving a shared recipe'**
  String get shareImportTitle;

  /// No description provided for @shareImportReadingPage.
  ///
  /// In en, this message translates to:
  /// **'Opening the page...'**
  String get shareImportReadingPage;

  /// No description provided for @shareImportReadingAi.
  ///
  /// In en, this message translates to:
  /// **'Reading the recipe from the post...'**
  String get shareImportReadingAi;

  /// No description provided for @shareImportNoRecipe.
  ///
  /// In en, this message translates to:
  /// **'Instagram and TikTok often keep the caption from other apps. In the post, long-press the caption, copy it, and paste it here.'**
  String get shareImportNoRecipe;

  /// No description provided for @shareImportShared.
  ///
  /// In en, this message translates to:
  /// **'What was shared'**
  String get shareImportShared;

  /// No description provided for @shareImportManual.
  ///
  /// In en, this message translates to:
  /// **'Write it myself'**
  String get shareImportManual;

  /// No description provided for @navBox.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get navBox;

  /// No description provided for @boxTitle.
  ///
  /// In en, this message translates to:
  /// **'My recipes'**
  String get boxTitle;

  /// No description provided for @boxWhatToCook.
  ///
  /// In en, this message translates to:
  /// **'What can I cook?'**
  String get boxWhatToCook;

  /// No description provided for @boxSearch.
  ///
  /// In en, this message translates to:
  /// **'Search my recipes'**
  String get boxSearch;

  /// No description provided for @boxAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get boxAll;

  /// No description provided for @boxNewCollection.
  ///
  /// In en, this message translates to:
  /// **'New collection'**
  String get boxNewCollection;

  /// No description provided for @boxCollectionHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Weeknight dinners'**
  String get boxCollectionHint;

  /// No description provided for @boxCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get boxCreate;

  /// No description provided for @boxEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your recipe box is empty. Save a recipe with the heart, share a post or page to the app, or add your own.'**
  String get boxEmpty;

  /// No description provided for @boxNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No recipes here yet.'**
  String get boxNoMatch;

  /// No description provided for @boxAdd.
  ///
  /// In en, this message translates to:
  /// **'Add recipe'**
  String get boxAdd;

  /// No description provided for @boxDeleteCollection.
  ///
  /// In en, this message translates to:
  /// **'Delete the collection \"{name}\"? The recipes stay saved.'**
  String boxDeleteCollection(String name);

  /// No description provided for @boxMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String boxMinutes(int minutes);

  /// No description provided for @boxCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get boxCollections;

  /// No description provided for @recipeSource.
  ///
  /// In en, this message translates to:
  /// **'Original: {site}'**
  String recipeSource(String site);

  /// No description provided for @shareImportPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the recipe or caption here'**
  String get shareImportPasteHint;

  /// No description provided for @shareImportPasteClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get shareImportPasteClipboard;

  /// No description provided for @shareImportPasteAction.
  ///
  /// In en, this message translates to:
  /// **'Read the recipe'**
  String get shareImportPasteAction;

  /// No description provided for @importNotTranslated.
  ///
  /// In en, this message translates to:
  /// **'Some of the text couldn\'t be translated and is still in the original language. You can edit it.'**
  String get importNotTranslated;

  /// No description provided for @refreshMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Update to my current location'**
  String get refreshMyLocation;

  /// No description provided for @locationRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read your current location, still using the previous one'**
  String get locationRefreshFailed;

  /// No description provided for @planTotalPartial.
  ///
  /// In en, this message translates to:
  /// **'to buy this week, not counting {count} items with no price'**
  String planTotalPartial(int count);

  /// No description provided for @planTotalUnknown.
  ///
  /// In en, this message translates to:
  /// **'Price unknown: none of the {count} items to buy has a price at this supermarket'**
  String planTotalUnknown(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'he'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'he':
      return AppLocalizationsHe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
