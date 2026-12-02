import 'package:conde_mobprog/main.dart';
import 'package:conde_mobprog/providers/profile_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('App loads HomeScreen with bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ProfileProvider(),
        child: const MainApp(),
      ),
    );

    expect(find.text('Home'), findsNothing); // labels are hidden
    expect(find.byType(MainApp), findsOneWidget);
  });
}