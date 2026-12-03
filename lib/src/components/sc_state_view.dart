import 'package:material_ui/material_ui.dart';

import '../foundation/sc_spacing.dart';
import '../icons/sc_icon.dart';
import '../theme/sc_theme.dart';
import 'sc_button.dart';
import 'sc_card.dart';

/// Standard async/UI states handled by [ScStateView].
enum ScViewState { loading, content, empty, error }

/// Declarative state container for loading, content, empty, and error UI
/// with built-in Square Circle defaults and zero-overflow constraints.
class ScStateView extends StatelessWidget {
  /// Creates a state view driven by [state].
  const ScStateView({
    super.key,
    required this.state,
    required this.child,
    this.loading,
    this.empty,
    this.error,
    this.emptyTitle = 'Nothing here yet',
    this.emptyMessage = 'Items will appear here once available.',
    this.errorTitle = 'Something went wrong',
    this.errorMessage = 'Please check your connection and try again.',
    this.onRetry,
    this.retryLabel = 'Try again',
  });

  /// Current view state.
  final ScViewState state;

  /// Content displayed when [state] is [ScViewState.content].
  final Widget child;

  /// Optional custom loading widget.
  final Widget? loading;

  /// Optional custom empty state widget.
  final Widget? empty;

  /// Optional custom error state widget.
  final Widget? error;

  final String emptyTitle;
  final String emptyMessage;
  final String errorTitle;
  final String errorMessage;
  final VoidCallback? onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: switch (state) {
        ScViewState.content => KeyedSubtree(
            key: const ValueKey(ScViewState.content),
            child: child,
          ),
        ScViewState.loading => KeyedSubtree(
            key: const ValueKey(ScViewState.loading),
            child: loading ?? _DefaultLoadingView(),
          ),
        ScViewState.empty => KeyedSubtree(
            key: const ValueKey(ScViewState.empty),
            child: empty ??
                _DefaultStatusCard(
                  iconName: 'folder',
                  title: emptyTitle,
                  message: emptyMessage,
                ),
          ),
        ScViewState.error => KeyedSubtree(
            key: const ValueKey(ScViewState.error),
            child: error ??
                _DefaultStatusCard(
                  iconName: 'alert',
                  title: errorTitle,
                  message: errorMessage,
                  isError: true,
                  actionLabel: onRetry != null ? retryLabel : null,
                  onAction: onRetry,
                ),
          ),
      },
    );
  }
}

class _DefaultLoadingView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(ScSpacing.xl),
        child: SizedBox.square(
          dimension: 28,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: theme.colors.primary,
          ),
        ),
      ),
    );
  }
}

class _DefaultStatusCard extends StatelessWidget {
  const _DefaultStatusCard({
    required this.iconName,
    required this.title,
    required this.message,
    this.isError = false,
    this.actionLabel,
    this.onAction,
  });

  final String iconName;
  final String title;
  final String message;
  final bool isError;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: ScCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScIcon(
                name: iconName,
                size: 32,
                color: isError ? theme.colors.error : theme.colors.textMuted,
              ),
              const SizedBox(height: ScSpacing.sm),
              Text(
                title,
                style: theme.typography.title,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ScSpacing.xxs),
              Text(
                message,
                style: theme.typography.bodyMuted,
                textAlign: TextAlign.center,
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: ScSpacing.md),
                ScButton(
                  label: actionLabel!,
                  size: ScButtonSize.sm,
                  onPressed: onAction,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

