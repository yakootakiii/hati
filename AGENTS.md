# Repository Guidelines

## Project Structure

Hati is a Flutter bill-splitting app backed by Supabase. The entry point is `lib/main.dart`. App routing and theme live in `lib/app/`, shared code in `lib/core/`, and feature code in `lib/features/<feature>/`, typically split into `domain/`, `data/`, and `presentation/`. Flutter tests live in `test/`, with shared fakes and harnesses in `test/support/`. Supabase migrations, Edge Functions, and SQL tests live under `supabase/`. App fonts and icons are in `assets/`. Firebase Hosting serves the landing, invite, and legal pages from `hosting/public/`.

## Build, Test, and Development

- Run `flutter pub get` to install dependencies and `dart run build_runner build --delete-conflicting-outputs` to regenerate Dart code after changing generator inputs.
- Copy `.env.example` to `.env`, fill in the Supabase values, and start the app with `flutter run --dart-define-from-file=.env`. See the README for Android Firebase setup.
- Run `flutter analyze` for static checks and `flutter test` for the Flutter suite.
- Run `PGBIN=/path/to/postgres/bin tool/run_sql_tests_local.sh` to apply migrations and test them against local Postgres.
- Run `tool/build_web.sh` to build the Flutter web app for Firebase Hosting.

## Coding Style

Use two-space indentation, format Dart changes with `dart format`, and follow `analysis_options.yaml`. Use `snake_case.dart` filenames, `UpperCamelCase` types, and `lowerCamelCase` functions and variables. Declare return types and prefer `final` locals and `const` constructors where applicable. Keep money in integer minor units and run `tool/check_no_float_money.sh` when changing money or split calculations.

## Testing Guidelines

Name Flutter tests `*_test.dart` and mirror the relevant source area. Run focused tests with commands like `flutter test test/core/split/split_engine_test.dart`. Put database tests in `supabase/tests/*_test.sql`. Cover changed behavior, including rounding for split changes and access checks for row-level security changes.

## Commits and Pull Requests

Recent commits use short, plain-language subjects, such as “Add a web app, so iPhones can use Hati”. In pull requests, summarize the change and verification, link related issues when available, and include screenshots for visible UI changes.
