import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/data/services/app_info_service.dart';
import 'package:movielog/screens/about_screen.dart';
import 'package:movielog/view_models/about_view_model.dart';
import 'package:provider/provider.dart';

class _FakeAppInfoService extends AppInfoService {
  @override
  Future<String> getVersionLabel() async => '1.0.0 (1)';
}

void main() {
  testWidgets('AboutScreen shows app name, version and TMDB notice',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AboutViewModel>(
          create: (_) => AboutViewModel(_FakeAppInfoService())..load(),
          child: const AboutScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('앱 정보'), findsOneWidget);
    expect(find.text('MovieLog'), findsOneWidget);
    expect(find.textContaining('1.0.0 (1)'), findsOneWidget);
    expect(find.textContaining('This product uses the TMDB API'), findsOneWidget);
  });
}