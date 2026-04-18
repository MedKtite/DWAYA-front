import 'dart:math' as math;
import 'package:dwaya/providers/appointment_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PaginationWidget extends ConsumerWidget {
  const PaginationWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appointmentProvider);
    final currentPage = state.currentPage + 1;
    final totalPages = state.totalPages;
    final totalElements = state.totalElements;
    final isLoading = state.isLoading;

    if (totalPages <= 1) return const SizedBox.shrink();

    final themeMode = ref.read(themeModeProvider);
    final isSmallScreen = MediaQuery.of(context).size.width < 420;
    const accentColor = Color(0xFF3676C8);

    void onPageChanged(int page) {
      ref.read(appointmentProvider.notifier).fetchDoctors(page - 1);
    }

    final bool hasMore = currentPage < totalPages;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: themeMode.surfaceColor2,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: themeMode.borderColor),
        boxShadow: [
          BoxShadow(
            color: themeMode.shadowColor,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Page $currentPage sur $totalPages',
                style: TextStyle(
                  fontSize: isSmallScreen ? 9.5 : 11.5,
                  fontWeight: FontWeight.w500,
                  color: themeMode.secondaryTextColor,
                ),
              ),
              Text(
                '$totalElements résultats',
                style: TextStyle(
                  fontSize: isSmallScreen ? 9.5 : 11.5,
                  color: themeMode.secondaryTextColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPageButton(
                icon: Icons.first_page,
                onTap: currentPage > 1 ? () => onPageChanged(1) : null,
                enabled: currentPage > 1,
                accentColor: accentColor,
                themeMode: themeMode,
                isSmallScreen: isSmallScreen,
              ),
              _buildPageButton(
                icon: Icons.chevron_left,
                onTap: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
                enabled: currentPage > 1,
                accentColor: accentColor,
                themeMode: themeMode,
                isSmallScreen: isSmallScreen,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _buildCompactPageNumbers(
                        context: context,
                        currentPage: currentPage,
                        totalPages: totalPages,
                        accentColor: accentColor,
                        themeMode: themeMode,
                        onPageChanged: onPageChanged,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              _buildPageButton(
                icon: Icons.chevron_right,
                onTap: hasMore ? () => onPageChanged(currentPage + 1) : null,
                enabled: hasMore,
                accentColor: accentColor,
                themeMode: themeMode,
                isSmallScreen: isSmallScreen,
              ),
              _buildPageButton(
                icon: Icons.last_page,
                onTap: hasMore ? () => onPageChanged(totalPages) : null,
                enabled: hasMore,
                accentColor: accentColor,
                themeMode: themeMode,
                isSmallScreen: isSmallScreen,
              ),
            ],
          ),
          if (isLoading)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: LinearProgressIndicator(
                backgroundColor: themeMode.surfaceColor2,
                color: accentColor,
                minHeight: 2,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPageButton({
    required IconData icon,
    required VoidCallback? onTap,
    required bool enabled,
    required Color accentColor,
    required AppThemeMode themeMode,
    required bool isSmallScreen,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: themeMode.isDark ? themeMode.surfaceColor2 : Colors.grey.shade50,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: themeMode.borderColor),
          ),
          child: Icon(icon, size: 16, color: themeMode.secondaryTextColor),
        ),
      ),
    );
  }

  List<Widget> _buildCompactPageNumbers({
    required BuildContext context,
    required int currentPage,
    required int totalPages,
    required Color accentColor,
    required AppThemeMode themeMode,
    required void Function(int) onPageChanged,
  }) {
    final List<Widget> pageWidgets = [];
    int pagesToShow = MediaQuery.of(context).size.width > 360 ? 5 : 3;
    int startPage = math.max(1, currentPage - (pagesToShow ~/ 2));
    int endPage = math.min(totalPages, startPage + pagesToShow - 1);

    if (endPage == totalPages) {
      startPage = math.max(1, endPage - pagesToShow + 1);
    }

    if (startPage > 1) {
      pageWidgets.add(_buildNumberButton(page: 1, currentPage: currentPage, accentColor: accentColor, themeMode: themeMode, onPageChanged: onPageChanged));
      if (startPage > 2) pageWidgets.add(_buildEllipsis());
    }

    for (int i = startPage; i <= endPage; i++) {
      pageWidgets.add(_buildNumberButton(page: i, currentPage: currentPage, accentColor: accentColor, themeMode: themeMode, onPageChanged: onPageChanged));
    }

    if (endPage < totalPages) {
      if (endPage < totalPages - 1) pageWidgets.add(_buildEllipsis());
      pageWidgets.add(_buildNumberButton(page: totalPages, currentPage: currentPage, accentColor: accentColor, themeMode: themeMode, onPageChanged: onPageChanged));
    }

    return pageWidgets;
  }

  Widget _buildNumberButton({
    required int page,
    required int currentPage,
    required Color accentColor,
    required AppThemeMode themeMode,
    required void Function(int) onPageChanged,
  }) {
    final bool isSelected = page == currentPage;
    final int digitCount = page.toString().length;
    final double buttonWidth = digitCount <= 2 ? 28 : 28 + (digitCount - 2) * 8.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onPageChanged(page),
          borderRadius: BorderRadius.circular(4),
          child: Container(
            constraints: BoxConstraints(minWidth: buttonWidth),
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isSelected ? accentColor : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: isSelected ? accentColor : themeMode.borderColor,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              '$page',
              style: TextStyle(
                color: isSelected ? Colors.white : themeMode.secondaryTextColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.visible,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return const SizedBox(
      width: 16,
      child: Center(
        child: Text(
          '•••',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
          ),
        ),
      ),
    );
  }
}
