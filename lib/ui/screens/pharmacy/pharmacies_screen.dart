import 'dart:async';

import 'package:dwaya/models/pharmacy/pharmacy_model.dart';
import 'package:dwaya/providers/pharmacy_provider.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/ui/widgets/common/custom_app_bar.dart';
import 'package:dwaya/ui/widgets/common/custom_navbar.dart';
import 'package:dwaya/ui/widgets/pharmacy/pharmacy_card.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// Filter enum
// ---------------------------------------------------------------------------

enum PharmacyFilter { all, garde, open24h }

extension PharmacyFilterLabel on PharmacyFilter {
  String get label {
    switch (this) {
      case PharmacyFilter.all:
        return 'All';
      case PharmacyFilter.garde:
        return 'Garde mode';
      case PharmacyFilter.open24h:
        return 'Open 24/7';
    }
  }

  Color? get dotColor {
    switch (this) {
      case PharmacyFilter.all:
        return null;
      case PharmacyFilter.garde:
        return const Color(0xFF00897B);
      case PharmacyFilter.open24h:
        return AppColors.primary;
    }
  }
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class PharmaciesScreen extends ConsumerStatefulWidget {
  const PharmaciesScreen({super.key});

  @override
  ConsumerState<PharmaciesScreen> createState() => _PharmaciesScreenState();
}

class _PharmaciesScreenState extends ConsumerState<PharmaciesScreen> {
  int _currentNavIndex = 0;
  PharmacyFilter _filter = PharmacyFilter.all;

  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(pharmacyProvider.notifier).fetchPharmacies(0);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 450), () {
      ref.read(pharmacyProvider.notifier).fetchPharmacies(
            0,
            name: query.trim().isEmpty ? null : query.trim(),
          );
    });
  }

  void _onFilterChanged(PharmacyFilter filter) {
    setState(() => _filter = filter);
  }

  List<PharmacyModel> _applyFilter(List<PharmacyModel> all) {
    if (_filter == PharmacyFilter.all) return all;
    return all.where((p) {
      final status = _deriveStatus(p);
      if (_filter == PharmacyFilter.garde) return status == PharmacyStatus.garde;
      if (_filter == PharmacyFilter.open24h) {
        return status == PharmacyStatus.open24h;
      }
      return true;
    }).toList();
  }

  PharmacyStatus _deriveStatus(PharmacyModel pharmacy) {
    final hours =
        pharmacy.openingHours?.join(' ').toLowerCase() ?? '';
    if (hours.contains('24')) return PharmacyStatus.open24h;
    if (hours.contains('garde')) return PharmacyStatus.garde;
    return PharmacyStatus.open;
  }

  String _openTimeText(PharmacyModel pharmacy) {
    final hours = pharmacy.openingHours;
    if (hours == null || hours.isEmpty) return 'Ouvre à 9h00';
    final first = hours.first;
    final match = RegExp(r'(\d{1,2})[:hH](\d{2})?').firstMatch(first);
    if (match != null) {
      final h = match.group(1)!;
      final m = match.group(2) ?? '00';
      return 'Ouvre à ${h}h$m';
    }
    return first.length > 22 ? '${first.substring(0, 22)}…' : first;
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final state = ref.watch(pharmacyProvider);
    final filtered = _applyFilter(state.pharmacies);
    final hasMore = state.currentPage + 1 < state.totalPages;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        titleText: 'Pharmacist',
        centerTitle: true,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        onLeadingPressed: () => Navigator.pop(context),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: CustomScrollView(
              slivers: [
                // ── Search bar ──────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade100),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.search,
                                  color: Colors.grey.shade400,
                                  size: 22,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _searchController,
                                    onChanged: _onSearchChanged,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black87,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: 'Search here',
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade400,
                                        fontSize: 14,
                                      ),
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade100),
                          ),
                          child: Icon(
                            Icons.tune,
                            color: Colors.black87,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Filter chips ────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Row(
                      children: PharmacyFilter.values.map((f) {
                        final selected = _filter == f;
                        return Padding(
                          padding: EdgeInsets.only(
                            right: f != PharmacyFilter.open24h ? 10 : 0,
                          ),
                          child: _FilterChip(
                            filter: f,
                            selected: selected,
                            onTap: () => _onFilterChanged(f),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 16)),

                // ── Loading (initial) ───────────────────────────────────
                if (state.isLoading && filtered.isEmpty)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (filtered.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.local_pharmacy_outlined,
                            size: 56,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Aucune pharmacie trouvée',
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final pharmacy = filtered[index];
                          final status = _deriveStatus(pharmacy);
                          final showMap = status == PharmacyStatus.garde &&
                              pharmacy.latitude != null &&
                              pharmacy.longitude != null;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: PharmacyCard(
                              pharmacy: pharmacy,
                              themeMode: themeMode,
                              status: status,
                              showMap: showMap,
                              openTimeText: _openTimeText(pharmacy),
                              distanceKm: null, // GPS distance can be wired later
                              onDirections: () {},
                              onChat: () {},
                              onFavorite: () {},
                            ),
                          );
                        },
                        childCount: filtered.length,
                      ),
                    ),
                  ),

                  // ── Load more / loading indicator ───────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                      child: state.isLoading
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : hasMore
                              ? _LoadMoreButton(
                                  onTap: () => ref
                                      .read(pharmacyProvider.notifier)
                                      .fetchPharmacies(
                                        state.currentPage + 1,
                                        name: _searchController.text.trim()
                                                .isEmpty
                                            ? null
                                            : _searchController.text.trim(),
                                      ),
                                )
                              : state.pharmacies.isNotEmpty
                                  ? Padding(
                                      padding:
                                          const EdgeInsets.symmetric(vertical: 16),
                                      child: Center(
                                        child: Text(
                                          '${state.totalElements} pharmacies',
                                          style: TextStyle(
                                            color: Colors.grey.shade400,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // ── Bottom nav ──────────────────────────────────────────────
          Align(
            alignment: Alignment.bottomCenter,
            child: CustomBottomNavBar(
              currentIndex: _currentNavIndex,
              onTap: (i) => setState(() => _currentNavIndex = i),
              themeMode: themeMode,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Filter chip widget
// ---------------------------------------------------------------------------

class _FilterChip extends StatelessWidget {
  final PharmacyFilter filter;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.filter,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!selected && filter.dotColor != null) ...[
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: filter.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              filter.label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.grey.shade700,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Load more button
// ---------------------------------------------------------------------------

class _LoadMoreButton extends StatelessWidget {
  final VoidCallback onTap;

  const _LoadMoreButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
          minimumSize: const Size(double.infinity, 44),
        ),
        child: const Text(
          'Voir plus',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
    );
  }
}
