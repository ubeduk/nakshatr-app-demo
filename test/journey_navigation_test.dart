import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:nakshatr/app/bindings/initial_binding.dart';
import 'package:nakshatr/app/routes/app_pages.dart';
import 'package:nakshatr/app/routes/app_routes.dart';
import 'package:nakshatr/modules/home/controllers/home_shell_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('tapping a journey day opens mission detail without error', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(














































































































































































































































        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    // Persona Selector -> Student
    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();

    // Home shell -> Journey tab (index 1)
    await tester.tap(find.text('Journey'));
    await tester.pumpAndSettle();

    expect(find.text('30-Day Journey'), findsOneWidget);

    // Tap the Day 12 mission card ("Signal Lost", the active mission).
    await tester.scrollUntilVisible(find.text('Signal Lost'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Signal Lost'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Simulate Mission Completion'), findsOneWidget);

    // Tap the Day 11 mission card too ("Trace the Command", completed).
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Trace the Command'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Trace the Command'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('View Approaches'), findsOneWidget);

    // Back to Journey -> switch to the redesigned Timeline (winding path)
    // tab and confirm it renders and navigates just like the Missions tab.
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Timeline'), -200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Timeline'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('Signal Lost'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Signal Lost'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Simulate Mission Completion'), findsOneWidget);
  });

  testWidgets('alumni and employer flows render without error', (tester) async {
    // GetX keeps its dependency/route state in a process-wide singleton, so a
    // fresh test needs a clean slate before pumping a new GetMaterialApp.
    Get.reset();
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    // Persona Selector -> Alumni
    await tester.tap(find.text('Alumni'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('YOUR JOURNEY'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Add Alumni Work'), 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Alumni Work'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.scrollUntilVisible(find.text('All alumni work is reviewed before publication.'), 300);
    await tester.pumpAndSettle();
    expect(find.text('Submit for Review'), findsOneWidget);

    await tester.tap(find.text('Submit for Review'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Pending Review'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    // Switch to Alumni "Me" tab and back to Persona Selector.
    await tester.tap(find.text('Me'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Switch Persona'));
    await tester.pumpAndSettle();

    // Persona Selector -> Employer
    await tester.tap(find.text('Employer'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Discover Verified Talent'), findsOneWidget);

    await tester.tap(find.text('Browse Talent'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    // Recruiter visibility starts OFF, so no talent should be visible yet.
    expect(find.text('No matching talent'), findsOneWidget);
  });

  testWidgets('first-run tutorial shows, steps through, and can be skipped', (tester) async {
    Get.reset();
    // Standard way to give the shared_preferences plugin a real (empty)
    // backing store in tests instead of hitting an unmocked platform channel.
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // First-run tour should auto-show, starting with the welcome step.
    expect(find.text('Welcome to Nakshatr 👋'), findsOneWidget);

    // Step through: intro -> current mission -> Home -> Journey.
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Your Current Mission'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    // The "x of y" count moved off visible text and onto the progress
    // dots' tooltip now that the dots themselves are the primary cue.
    expect(find.byTooltip('3 of 7'), findsOneWidget);

    // Skip out of the tour and confirm normal navigation resumes.
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Welcome to Nakshatr 👋'), findsNothing);

    await tester.tap(find.text('Journey'));
    await tester.pumpAndSettle();
    expect(find.text('30-Day Journey'), findsOneWidget);

    // Replaying the tour via the help icon should work even after dismissal.
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Take a tour'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Nakshatr 👋'), findsOneWidget);
  });

  testWidgets('batch teams, team work, and full profile detail all render', (tester) async {
    Get.reset();
    // Mark the student tour already seen so it doesn't intercept taps here.
    SharedPreferences.setMockInitialValues({'tutorial_seen_student': true});
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Me tab -> full profile detail.
    await tester.tap(find.text('Me'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Batch & Team'), findsOneWidget);

    // Force the Mission History section (and its per-entry Obx — the thing
    // that actually broke) to build by scrolling it into view.
    await tester.drag(find.byType(ListView).first, const Offset(0, -1000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Mission History'), findsOneWidget);
    // A non-Mission-12 entry rendering here proves the per-item Obx (which
    // previously threw "improper use of GetX" for exactly this case) works.
    expect(find.text('Trace the Command'), findsOneWidget);

    // Me tab -> Team Vega -> Team Work section (real mission data).
    await tester.drag(find.byType(ListView).first, const Offset(0, 1000));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Team Vega'), 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Team Vega'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    // Team Vega's page now has a second (nested, horizontal) Scrollable for
    // the evidence strip once it's built, so scrollUntilVisible's default
    // auto-resolved scrollable (which requires exactly one match) breaks —
    // pin it to the outer page ListView explicitly.
    final teamPageScrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.text('Team Work'), 300, scrollable: teamPageScrollable);
    await tester.pumpAndSettle();
    expect(find.text('Team Work'), findsOneWidget);
    // The mission summary text is unique to this card (Mission History on
    // the Me tab, still mounted underneath, shows the same title without it).
    expect(find.textContaining('Team Vega traced how a command signal'), findsOneWidget);

    // Team Vega -> View Batch -> every other team should now be a real page,
    // not a "coming soon" snackbar.
    await tester.scrollUntilVisible(find.text('View Batch'), 300, scrollable: teamPageScrollable);
    await tester.pumpAndSettle();
    await tester.tap(find.text('View Batch'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('Team Orion'), 200);
    await tester.pumpAndSettle();
    expect(find.text('Team Orion'), findsOneWidget);

    await tester.tap(find.text('Team Orion'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.textContaining('continuity-test-first'), 300);
    await tester.pumpAndSettle();
    // Team Vega's page is still mounted underneath in the nav stack (also
    // has its own "Team Work" section), so allow 1+ rather than exactly 1.
    expect(find.text('Team Work'), findsWidgets);
    // This highlight text is unique to Team Orion's own work item.
    expect(find.textContaining('continuity-test-first'), findsOneWidget);
    expect(find.text('Team profile'), findsNothing);
  });

  testWidgets('explore tab filters by tab and search, and navigates to a team', (tester) async {
    Get.reset();
    // The Explore redesign packs a fixed header + search bar + filter tabs
    // above a GridView, which leaves little vertical room on the default
    // (short, 800x600) test surface — short enough that the first grid row
    // renders underneath the floating bottom nav bar's hit-test area. Use a
    // realistic phone-sized surface so on-screen positions match a real
    // device instead of that compressed default.
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();

    // The center "Fly" hub has no text label, so target it via the same
    // GlobalKey the tutorial overlay uses to spotlight it.
    final shell = Get.find<HomeShellController>();
    await tester.tap(find.byKey(shell.navExploreKey));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Default "For You" launcher grid. The page has its own filter-tabs
    // Scrollable in addition to the content GridView, so scrollUntilVisible's
    // default auto-resolved scrollable (which requires exactly one match)
    // breaks — pin it to the content grid explicitly.
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Previous Batches'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('All Teams'), 200, scrollable: find.byType(Scrollable).last);
    await tester.pumpAndSettle();
    expect(find.text('All Teams'), findsOneWidget);

    // Switch to the Approaches tab via the filter chip — starts locked
    // (Mission 12 not yet completed).
    await tester.tap(find.text('Approaches'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Locked'), findsOneWidget);

    // Switch to the Teams tab and confirm every team is browsable, not
    // just Team Vega.
    await tester.tap(find.text('Teams'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Team Vega'), findsOneWidget);
    expect(find.text('Team Orion'), findsOneWidget);

    // The search box should live-filter the current tab's grid.
    await tester.enterText(find.byType(TextField), 'Vega');
    await tester.pumpAndSettle();
    expect(find.text('Team Vega'), findsOneWidget);
    expect(find.text('Team Orion'), findsNothing);

    await tester.tap(find.text('Team Vega'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('Team Work'), 300, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    expect(find.text('Team Work'), findsWidgets);
  });

  testWidgets('every completed journey day opens its own mission detail with evidence', (tester) async {
    Get.reset();
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Journey'));
    await tester.pumpAndSettle();

    // Day 1 ("Wake the System") previously had no missionId and wasn't
    // tappable at all — now every completed day has real Mission + Evidence
    // data behind it.
    await tester.scrollUntilVisible(find.text('Wake the System'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wake the System'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Wake the System'), findsOneWidget);
    expect(find.text('Your Evidence'), findsOneWidget);
    expect(find.textContaining('Boot sequence photo'), findsOneWidget);
    // Day 1 has no approachIds, so the "View Approaches" CTA (which only
    // makes sense for missions with real other-team approach data) must
    // not appear and lead nowhere.
    expect(find.text('View Approaches'), findsNothing);

    // Day 8 ("Isolate the Fault") has two evidence items and two
    // competencies tagged — confirm the richer detail renders too.
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Isolate the Fault'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Isolate the Fault'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('What You Demonstrated'), findsOneWidget);
    expect(find.textContaining('Isolated component photo'), findsOneWidget);
    expect(find.textContaining('Bench-test reading confirming the fault'), findsOneWidget);
  });

  testWidgets('the animated tutorial completes end to end for every persona', (tester) async {
    // The redesigned TutorialOverlay (gradient card, gliding spotlight,
    // animated progress dots) is one shared widget used by all three
    // personas' tours. Only the Student tour was covered by an existing
    // test — this steps every persona's tour through to completion to
    // catch anything that only breaks for Alumni's or Employer's step
    // count/target layout.
    Get.reset();
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.personaSelector,
        initialBinding: InitialBinding(),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    Future<void> stepThroughTour(int totalSteps) async {
      expect(find.byTooltip('1 of $totalSteps'), findsOneWidget);
      for (var step = 2; step <= totalSteps; step++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byTooltip('$step of $totalSteps'), findsOneWidget);
      }
      // Final step's button reads "Got it", not "Next".
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byTooltip('1 of $totalSteps'), findsNothing);
    }

    // Student: Welcome + Current Mission + 5 nav steps = 7.
    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();
    await stepThroughTour(7);

    // Alumni: Welcome + Your Journey + 5 nav steps = 7.
    await tester.tap(find.text('Me'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Switch Persona'), 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Switch Persona'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Alumni'));
    await tester.pumpAndSettle();
    await stepThroughTour(7);

    // Employer: Welcome + Discover + Opportunities + Invitations +
    // Recommended Talent = 5, and uses its own persistent Stack overlay
    // (no HomeShell/IndexedStack), so it exercises a different mounting
    // path than the other two.
    await tester.tap(find.text('Me'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Switch Persona'), 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Switch Persona'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Employer'));
    await tester.pumpAndSettle();
    await stepThroughTour(5);
  });
}
