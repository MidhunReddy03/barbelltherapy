import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/app_image.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/status_pill.dart';
import '../../domain/membership_status.dart';

/// Member card preview (spec 6.4 success screen): photo, name, member code,
/// QR of the member code, plan and end date. Also rendered offstage for
/// "Share member card (image)" capture.
class MemberCard extends StatelessWidget {
  const MemberCard({
    super.key,
    required this.gymName,
    required this.memberName,
    required this.memberCode,
    required this.planName,
    required this.endsLabel,
    this.photoPath,
    this.status,
    this.size = const Size(340, 200),
  });

  final String gymName;
  final String memberName;
  final String memberCode;
  final String planName;
  final String endsLabel;
  final String? photoPath;
  final MembershipStatus? status;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width,
      height: size.height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF101216), Color(0xFF1D2028)],
        ),
        borderRadius: BorderRadius.circular(AppColors.radius),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.45), width: 1.2),
      ),
      child: Row(
        children: [
          // Crimson iron left accent bar
          Container(
            width: 5,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.horizontal(left: Radius.circular(AppColors.radius)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const BarbellCrest(size: 22),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                gymName.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                  color: AppColors.textPrimaryDark,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 44,
                                height: 44,
                                color: AppColors.surfaceRaisedDark,
                                child: (photoPath != null && photoPath!.isNotEmpty)
                                    ? AppImage.view(photoPath)
                                    : const Icon(
                                        Icons.person,
                                        color: AppColors.textSecondaryDark,
                                      ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    memberName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimaryDark,
                                    ),
                                  ),
                                  Text(
                                    memberCode,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accentHighlight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          planName.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                            color: AppColors.textPrimaryDark,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          endsLabel,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: QrImageView(
                          data: memberCode,
                          size: 86,
                          backgroundColor: Colors.white,
                          eyeStyle: const QrEyeStyle(
                            eyeShape: QrEyeShape.square,
                            color: Colors.black,
                          ),
                          dataModuleStyle: const QrDataModuleStyle(
                            color: Colors.black,
                            dataModuleShape: QrDataModuleShape.square,
                          ),
                        ),
                      ),
                      const Spacer(),
                      if (status != null) StatusPill(status: status!, compact: true),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
