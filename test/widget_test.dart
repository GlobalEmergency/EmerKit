import 'package:emerkit/app.dart';
import 'package:emerkit/shared/presentation/theme/app_theme.dart';
import 'package:emerkit/shared/presentation/widgets/screen_info_helper.dart'
    as reference;
import 'package:emerkit/shared/presentation/widgets/tool_screen_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Opens Glasgow as a Material page and returns to the tool list',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EmerKitApp());
    await tester.pump();
    expect(find.text('Herramientas para profesionales sanitarios'),
        findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    final glasgow = find.text('Glasgow');
    await tester.ensureVisible(glasgow);
    await tester.tap(glasgow);
    await tester.pumpAndSettle();

    final heading = find.text('Escala de Glasgow');
    expect(heading, findsOneWidget);
    final route = ModalRoute.of(tester.element(heading));
    expect(route?.settings, isA<MaterialPage<void>>());

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(glasgow, findsOneWidget);
  });

  final modes = ValueVariant<ThemeMode>({ThemeMode.light, ThemeMode.dark});
  testWidgets('Tool modals remain readable and dismissible with large text',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: modes.currentValue,
      home: ToolScreenBase(
        title: 'Frecuencia Respiratoria',
        toolBody: const SizedBox(),
        infoBody: const Text('Contenido de la herramienta'),
        onReset: () => fail('Cancelling must preserve the tool state'),
      ),
    ));
    await tester.tap(find.byTooltip('Info'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final infoContent = find.text('Contenido de la herramienta');
    expect(infoContent, findsOneWidget);
    expect(ModalRoute.of(tester.element(infoContent))?.barrierColor,
        Colors.black54);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(infoContent, findsNothing);

    await tester.tap(find.byTooltip('Reiniciar'));
    await tester.pumpAndSettle();
    final cancel = find.text('Cancelar');
    expect(ModalRoute.of(tester.element(cancel))?.barrierColor, Colors.black54);
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect(cancel, findsNothing);
  }, variant: modes);

  testWidgets('A reference screen opens and closes its shared info sheet',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        appBar: AppBar(actions: [
          Builder(
              builder: (context) => reference.buildInfoAction(
                    context,
                    'Electrodos ECG',
                    const [Text('Información de electrodos')],
                  )),
        ]),
      ),
    ));
    await tester.tap(find.byTooltip('Información'));
    await tester.pumpAndSettle();
    expect(find.text('Electrodos ECG'), findsOneWidget);
    expect(find.text('Información de electrodos'), findsOneWidget);
    expect(tester.widget<Icon>(find.byIcon(Icons.menu_book)).color, isNull);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Información de electrodos'), findsNothing);
  });
}
