/// Step 1: Understand What We Are Testing
/// In a clean architecture Flutter app, we test business logic components separately from the UI:
/// - Use Cases: Handle specific business actions (like fetching audio tracks).
/// - BLoCs / Cubits: Handle screen state changes and user interactions.
///
/// We follow the AAA (Arrange, Act, Assert) pattern and BDD (Behavior-Driven Development)
/// naming convention (`given... when... then...`) in every test.
library;

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/features/about/bloc/about_bloc.dart';
import 'package:maxler_player/features/about/bloc/about_event.dart';
import 'package:maxler_player/features/about/bloc/about_state.dart';

void main() {
  group('AboutBloc', () {
    // Test following BDD naming convention: given [context] when [action] then [result]
    test(
      'given new AboutBloc when instantiated then initial state is correct',
      () {
        // 1. ARRANGE & 2. ACT
        final bloc = AboutBloc();

        // 3. ASSERT
        expect(bloc.state, const AboutState());
        bloc.close();
      },
    );

    // Test following BDD naming convention: given [context] when [action] then [result]
    blocTest<AboutBloc, AboutState>(
      'given CheckUpdateEvent when added then emits updated states',
      build: () => AboutBloc(),
      act: (bloc) => bloc.add(const CheckUpdateEvent()),
      wait: const Duration(milliseconds: 1500),
      expect: () => [
        // State 1: Start checking update (isCheckingUpdate = true)
        const AboutState(isCheckingUpdate: true),
        // State 2: Finish checking update with status message
        const AboutState(
          isCheckingUpdate: false,
          updateStatus:
              'Maxler Player v1.0.0 is up to date • Latest Acoustic Engine',
        ),
      ],
    );
  });
}
