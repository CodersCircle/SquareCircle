import 'package:material_ui/material_ui.dart';

import '../foundation/sc_spacing.dart';
import '../icons/sc_icon.dart';
import '../responsive/sc_adaptive.dart';
import '../responsive/sc_breakpoints.dart';
import '../theme/sc_theme.dart';
import 'sc_button.dart';
import 'sc_card.dart';
import 'sc_input.dart';
import 'sc_state_view.dart';

/// Column definition for [ScDataTable].
@immutable
final class ScDataColumn<T> {
  const ScDataColumn({
    required this.label,
    required this.cellBuilder,
    this.flex = 1,
    this.numeric = false,
  });

  final String label;
  final Widget Function(BuildContext context, T row) cellBuilder;
  final int flex;
  final bool numeric;
}

/// Responsive data table with built-in search, pagination, empty state, and
/// automatic mobile card view fallback to prevent horizontal overflow.
class ScDataTable<T> extends StatefulWidget {
  const ScDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.searchMatcher,
    this.searchHint = 'Search records...',
    this.pageSize = 6,
    this.onRowTap,
    this.emptyTitle = 'No matching records',
    this.emptyMessage = 'Try adjusting your search or filters.',
  });

  final List<ScDataColumn<T>> columns;
  final List<T> rows;

  /// Optional search predicate. When provided, renders a built-in [ScInput]
  /// search bar above the table.
  final bool Function(T row, String query)? searchMatcher;

  final String searchHint;
  final int pageSize;
  final ValueChanged<T>? onRowTap;
  final String emptyTitle;
  final String emptyMessage;

  @override
  State<ScDataTable<T>> createState() => _ScDataTableState<T>();
}

class _ScDataTableState<T> extends State<ScDataTable<T>> {
  String _query = '';
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final filtered = _query.trim().isEmpty || widget.searchMatcher == null
        ? widget.rows
        : widget.rows
            .where((row) => widget.searchMatcher!(row, _query.trim().toLowerCase()))
            .toList();

    final totalPages =
        filtered.isEmpty ? 1 : (filtered.length / widget.pageSize).ceil();
    final safePage = _page.clamp(0, totalPages - 1);
    final start = safePage * widget.pageSize;
    final end = (start + widget.pageSize).clamp(0, filtered.length);
    final pageRows = filtered.isEmpty ? <T>[] : filtered.sublist(start, end);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.searchMatcher != null) ...[
          ScInput(
            hintText: widget.searchHint,
            leading: const ScIcon(name: 'search', size: 18),
            onChanged: (value) => setState(() {
              _query = value;
              _page = 0;
            }),
          ),
          const SizedBox(height: ScSpacing.md),
        ],
        ScStateView(
          state: pageRows.isEmpty ? ScViewState.empty : ScViewState.content,
          emptyTitle: widget.emptyTitle,
          emptyMessage: widget.emptyMessage,
          child: ScAdaptiveBuilder(
            builder: (context, screenSize, _) {
              final useCards = screenSize == ScScreenSize.compact ||
                  screenSize == ScScreenSize.medium;

              if (useCards) {
                return Column(
                  children: [
                    for (var i = 0; i < pageRows.length; i++) ...[
                      if (i > 0) const SizedBox(height: ScSpacing.sm),
                      ScCard(
                        onTap: widget.onRowTap != null
                            ? () => widget.onRowTap!(pageRows[i])
                            : null,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (var c = 0; c < widget.columns.length; c++) ...[
                              if (c > 0) const SizedBox(height: 6),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 100,
                                    child: Text(
                                      widget.columns[c].label,
                                      style: theme.typography.meta,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: ScSpacing.xs),
                                  Expanded(
                                    child: widget.columns[c]
                                        .cellBuilder(context, pageRows[i]),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                );
              }

              return ScCard(
                padding: EdgeInsets.zero,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ScSpacing.md,
                        vertical: ScSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: theme.colors.divider),
                        ),
                      ),
                      child: Row(
                        children: [
                          for (final col in widget.columns)
                            Expanded(
                              flex: col.flex,
                              child: Text(
                                col.label,
                                textAlign: col.numeric
                                    ? TextAlign.end
                                    : TextAlign.start,
                                style: theme.typography.meta.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                      ),
                    ),
                    for (var i = 0; i < pageRows.length; i++)
                      InkWell(
                        onTap: widget.onRowTap != null
                            ? () => widget.onRowTap!(pageRows[i])
                            : null,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: ScSpacing.md,
                            vertical: ScSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            border: i < pageRows.length - 1
                                ? Border(
                                    bottom: BorderSide(
                                      color: theme.colors.divider,
                                    ),
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              for (final col in widget.columns)
                                Expanded(
                                  flex: col.flex,
                                  child: Align(
                                    alignment: col.numeric
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                    child: col.cellBuilder(
                                      context,
                                      pageRows[i],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        if (filtered.length > widget.pageSize) ...[
          const SizedBox(height: ScSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Page ${safePage + 1} of $totalPages (${filtered.length} items)',
                  style: theme.typography.meta,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ScButton(
                    label: 'Prev',
                    variant: ScButtonVariant.surface,
                    size: ScButtonSize.sm,
                    onPressed: safePage > 0
                        ? () => setState(() => _page = safePage - 1)
                        : null,
                  ),
                  const SizedBox(width: ScSpacing.xs),
                  ScButton(
                    label: 'Next',
                    variant: ScButtonVariant.surface,
                    size: ScButtonSize.sm,
                    onPressed: safePage < totalPages - 1
                        ? () => setState(() => _page = safePage + 1)
                        : null,
                  ),
                ],
              ),
            ],
          ),
        ],
      ],
    );
  }
}

