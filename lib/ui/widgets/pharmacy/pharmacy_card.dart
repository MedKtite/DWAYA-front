import 'package:dwaya/models/pharmacy/pharmacy_model.dart';
import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:dwaya/utils/themes/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

// ---------------------------------------------------------------------------
// Status enum
// ---------------------------------------------------------------------------

enum PharmacyStatus { open, closed, garde, open24h }

// ---------------------------------------------------------------------------
// Card widget
// ---------------------------------------------------------------------------

class PharmacyCard extends StatelessWidget {
  final PharmacyModel pharmacy;
  final PharmacyStatus status;
  final double? distanceKm;
  final bool showMap;
  final AppThemeMode themeMode;
  final String? openTimeText;
  final bool isFavorite;
  final VoidCallback? onDirections;
  final VoidCallback? onChat;
  final VoidCallback? onFavorite;

  const PharmacyCard({
    super.key,
    required this.pharmacy,
    required this.themeMode,
    this.status = PharmacyStatus.open,
    this.distanceKm,
    this.showMap = false,
    this.openTimeText,
    this.isFavorite = false,
    this.onDirections,
    this.onChat,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final hasMap =
        showMap && pharmacy.latitude != null && pharmacy.longitude != null;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top row: icon + info + star ──────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Pharmacy icon
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F1FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: pharmacy.imageUrl != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            pharmacy.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                _buildPharmacyIcon(),
                          ),
                        )
                      : _buildPharmacyIcon(),
                ),
                const SizedBox(width: 12),
                // Name + address
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              pharmacy.name ?? '–',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: onFavorite,
                            child: Icon(
                              Icons.star_rounded,
                              color: isFavorite
                                  ? Colors.amber
                                  : Colors.amber.shade300,
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _buildAddress(),
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Status + distance row ─────────────────────────────────────
            Row(
              children: [
                _buildStatusBadge(),
                const SizedBox(width: 12),
                if (distanceKm != null) ...[
                  Icon(
                    Icons.near_me,
                    size: 13,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${distanceKm!.toStringAsFixed(1)}km',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),

            // ── Map section ───────────────────────────────────────────────
            if (hasMap) ...[
              const SizedBox(height: 12),
              RepaintBoundary(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: 130,
                    child: IgnorePointer(
                      child: FlutterMap(
                        options: MapOptions(
                          initialCenter: LatLng(
                            pharmacy.latitude!,
                            pharmacy.longitude!,
                          ),
                          initialZoom: 15,
                          interactionOptions: const InteractionOptions(
                            flags: InteractiveFlag.none,
                          ),
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.dwaya.app',
                          ),
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: LatLng(
                                  pharmacy.latitude!,
                                  pharmacy.longitude!,
                                ),
                                child: const Icon(
                                  Icons.location_pin,
                                  color: AppColors.primary,
                                  size: 32,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 12),

            // ── Action row ────────────────────────────────────────────────
            Row(
              children: [
                // Chat button
                GestureDetector(
                  onTap: onChat,
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.grey.shade500,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Open time
                Expanded(
                  child: Text(
                    openTimeText ?? '',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                // Directions button
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: onDirections,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Directions',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Widget _buildPharmacyIcon() {
    return const Center(
      child: Icon(
        Icons.local_pharmacy,
        color: AppColors.primary,
        size: 28,
      ),
    );
  }

  String _buildAddress() {
    return [
      pharmacy.streetAddress,
      pharmacy.cityRegion,
      pharmacy.region,
      'Morocco',
    ].where((e) => e != null && e.trim().isNotEmpty).join(', ');
  }

  Widget _buildStatusBadge() {
    late String text;
    late Color bgColor;
    late Color textColor;
    late Color borderColor;

    switch (status) {
      case PharmacyStatus.garde:
        text = 'ON-CALL (GARDE)';
        bgColor = const Color(0xFFE0F7F4);
        textColor = const Color(0xFF00897B);
        borderColor = const Color(0xFF00897B);
        break;
      case PharmacyStatus.closed:
        text = 'CLOSED';
        bgColor = Colors.grey.shade100;
        textColor = Colors.grey.shade500;
        borderColor = Colors.grey.shade300;
        break;
      case PharmacyStatus.open24h:
        text = 'OPEN 24/7';
        bgColor = const Color(0xFFE3F2FD);
        textColor = AppColors.primary;
        borderColor = AppColors.primary;
        break;
      case PharmacyStatus.open:
        text = 'OPEN';
        bgColor = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF388E3C);
        borderColor = const Color(0xFF388E3C);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: borderColor.withOpacity(0.6)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
