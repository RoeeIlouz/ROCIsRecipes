import 'package:go_router/go_router.dart';
import 'package:rocis_recipes/features/box/ui/recipe_box_screen.dart';
import 'package:provider/provider.dart';
import 'package:rocis_recipes/features/onboarding/onboarding_screen.dart';
import 'package:rocis_recipes/features/pantry/settings_repository.dart';
import 'package:rocis_recipes/features/recipes/recipe.dart';
import 'package:rocis_recipes/features/home/ui/home_screen.dart';
import 'package:rocis_recipes/features/pantry/ui/pantry_screen.dart';
import 'package:rocis_recipes/features/plan/ui/plan_screen.dart';
import 'package:rocis_recipes/features/prices/ui/stores_screen.dart';
import 'package:rocis_recipes/features/recipes/ui/cooking_mode_screen.dart';
import 'package:rocis_recipes/features/recipes/ui/recipe_detail_screen.dart';
import 'package:rocis_recipes/features/recipes/ui/recipe_editor_screen.dart';
import 'package:rocis_recipes/features/recipes/ui/suggestions_screen.dart';
import 'package:rocis_recipes/features/settings/ui/credits_screen.dart';
import 'package:rocis_recipes/features/share/ui/shared_import_screen.dart';
import 'package:rocis_recipes/features/shopping/ui/shopping_screen.dart';
import 'package:rocis_recipes/shared/ui/app_shell.dart';

GoRouter buildRouter({String initialLocation = '/'}) => GoRouter(
  initialLocation: initialLocation,
  // The first run goes through the setup once; it can be skipped.
  redirect: (context, state) {
    final done = context.read<SettingsRepository>().onboardingDone;
    if (!done && state.matchedLocation != '/onboarding') return '/onboarding';
    return null;
  },
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(path: '/', redirect: (context, state) => '/box'),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/box',
              builder: (context, state) => const RecipeBoxScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/pantry',
              builder: (context, state) => const PantryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/plan',
              builder: (context, state) => const PlanScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/shopping',
              builder: (context, state) => const ShoppingScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/recipe-edit',
      builder: (context, state) => RecipeEditorScreen(
        recipeId: state.uri.queryParameters['id'],
        draft: state.extra is Recipe ? state.extra as Recipe : null,
      ),
    ),
    GoRoute(
      path: '/import-shared',
      builder: (context, state) => SharedImportScreen(
        shared: state.extra is String ? state.extra as String : '',
      ),
    ),
    GoRoute(
      path: '/suggestions',
      builder: (context, state) => const SuggestionsScreen(),
    ),
    GoRoute(path: '/stores', builder: (context, state) => const StoresScreen()),
    GoRoute(
      path: '/credits',
      builder: (context, state) => const CreditsScreen(),
    ),
    GoRoute(
      path: '/recipe/:id',
      builder: (context, state) =>
          RecipeDetailScreen(recipeId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/cook/:id',
      builder: (context, state) =>
          CookingModeScreen(recipeId: state.pathParameters['id']!),
    ),
  ],
);
