import 'package:material_ui/material_ui.dart';
import 'info_bottom_sheet.dart' show showInfoSheet;

/// Reusable helper to show an info bottom sheet for static reference screens.
///
/// Call [buildInfoAction] to get an IconButton for AppBar actions.
/// Call [showScreenInfo] to open the modal bottom sheet directly.

IconButton buildInfoAction(
    BuildContext context, String title, List<Widget> children) {
  return IconButton(
    icon: const Icon(Icons.menu_book_outlined),
    tooltip: 'Información',
    onPressed: () => showScreenInfo(context, title, children),
  );
}

void showScreenInfo(BuildContext context, String title, List<Widget> children) {
  showInfoSheet(
    context,
    title: title,
    titleIcon: const Icon(Icons.menu_book, size: 22),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    ),
  );
}

/// Convenience builder for an info card section used inside the bottom sheet.
Widget buildInfoCard(String title, String body) {
  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Builder(builder: (context) {
            return Text(title, style: Theme.of(context).textTheme.titleSmall);
          }),
          const SizedBox(height: 8),
          Builder(builder: (context) {
            return Text(body,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(height: 1.5));
          }),
        ],
      ),
    ),
  );
}

/// Convenience builder for a references card at the end of the info sheet.
Widget buildReferencesCard(List<String> references) {
  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Builder(builder: (context) {
            final tt = Theme.of(context).textTheme;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.library_books,
                        size: 18, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text('Referencias', style: tt.titleSmall),
                  ],
                ),
                const SizedBox(height: 8),
                ...references.map(
                  (ref) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('\u2022 ', style: tt.bodyMedium),
                        Expanded(
                          child: Text(
                            ref,
                            style: tt.bodySmall?.copyWith(
                                fontStyle: FontStyle.italic, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    ),
  );
}
