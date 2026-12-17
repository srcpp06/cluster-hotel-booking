import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Bo'lim sarlavhasi: "Popular Facilities", "Search history" + ixtiyoriy "View more >".
class SectionTitle extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionTitle(this.title, {super.key, this.actionText, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: context.textStyles.title1.copyWith(
              fontWeight: FontWeight.w500,
              color: context.appColors.greyscale100,
            ),
          ),
        ),
        if (actionText != null) LinkText(actionText!, onTap: onAction),
      ],
    );
  }
}

/// Yashil "Room details >" uslubidagi havola.
class LinkText extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool chevron;

  const LinkText(this.text, {super.key, this.onTap, this.chevron = true});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: context.textStyles.title2.copyWith(
              fontWeight: FontWeight.w500,
              color: context.appColors.primary90,
            ),
          ),
          if (chevron)
            Icon(
              Icons.chevron_right_rounded,
              size: 20.r,
              color: context.appColors.primary90,
            ),
        ],
      ),
    );
  }
}

/// Chap — kulrang label, o'ng — qiymat.
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final bool boldValue;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.boldValue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20.r, color: context.appColors.greyscale75),
            Gap(8.w),
          ],
          Text(
            label,
            style: context.textStyles.paragraph1.copyWith(
              color: context.appColors.greyscale75,
            ),
          ),
          Gap(12.w),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style:
                  (boldValue
                          ? context.textStyles.title2
                          : context.textStyles.paragraph1)
                      .copyWith(color: context.appColors.greyscale100),
            ),
          ),
        ],
      ),
    );
  }
}

/// Uzuq-uzuq chiziq (Review kartochkasidagi ajratgich).
class DashedDivider extends StatelessWidget {
  const DashedDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final count = (c.maxWidth / 12).floor();
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              count,
              (_) => Container(
                width: 6,
                height: 1,
                color: context.appColors.greyscale50,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Assets'dagi rasmni yumaloq burchak bilan ko'rsatadi.
class AppImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final double? radius;

  const AppImage(this.path, {super.key, this.width, this.height, this.radius});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? 12.r),
      child: Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          width: width,
          height: height,
          color: context.appColors.greyscale30,
        ),
      ),
    );
  }
}

/// Rasmlar karuseli va pastidagi nuqtali indikator.
class ImageCarousel extends StatefulWidget {
  final List<String> images;
  final double height;
  final ValueChanged<int>? onTap;
  final double? radius;

  const ImageCarousel({
    super.key,
    required this.images,
    required this.height,
    this.onTap,
    this.radius,
  });

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius ?? 16.r),
        child: Stack(
          children: [
            PageView.builder(
              itemCount: widget.images.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => widget.onTap?.call(i),
                child: Image.asset(widget.images[i], fit: BoxFit.cover),
              ),
            ),
            Positioned(
              left: 16.w,
              bottom: 16.h,
              child: Row(
                spacing: 4.w,
                children: List.generate(
                  widget.images.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: i == _index ? 24.w : 8.r,
                    height: 8.r,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: i == _index ? 1 : .6,
                      ),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ma'lumot bo'lmaganda ko'rsatiladigan holat.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56.r, color: context.appColors.greyscale50),
            Gap(16.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.title1.copyWith(
                color: context.appColors.greyscale100,
              ),
            ),
            Gap(6.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textStyles.paragraph1.copyWith(
                color: context.appColors.greyscale75,
              ),
            ),
            if (action != null) ...[Gap(20.h), action!],
          ],
        ),
      ),
    );
  }
}

/// "Sat, 10 Oct 2025      1 Night • 1 Room  >" qatori.
class DateSummaryBar extends StatelessWidget {
  final DateTime checkIn;
  final int nights;
  final int rooms;
  final VoidCallback? onTap;
  final bool attached;

  const DateSummaryBar({
    super.key,
    required this.checkIn,
    required this.nights,
    required this.rooms,
    this.onTap,
    this.attached = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.appColors.greyscale05,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(attached ? 0 : 12.r),
        bottom: Radius.circular(12.r),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              Text(
                AppFormatters.date(checkIn),
                style: context.textStyles.title2.copyWith(
                  color: context.appColors.greyscale100,
                ),
              ),
              const Spacer(),
              Text(
                '${AppFormatters.nights(nights)} • $rooms Room',
                style: context.textStyles.paragraph1.copyWith(
                  color: context.appColors.greyscale75,
                ),
              ),
              if (onTap != null)
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20.r,
                  color: context.appColors.greyscale75,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pastki panel: "Total (Include tax)  $500 v        [Continue]".
class TotalBottomBar extends StatelessWidget {
  final num total;
  final String buttonText;
  final VoidCallback? onPressed;
  final VoidCallback? onTotalTap;
  final bool isLoading;

  const TotalBottomBar({
    super.key,
    required this.total,
    required this.buttonText,
    required this.onPressed,
    this.onTotalTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 12.h),
      decoration: BoxDecoration(
        color: context.appColors.greyscale0,
        border: Border(top: BorderSide(color: context.appColors.greyscale30)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: onTotalTap,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total (Include tax)',
                      style: context.textStyles.paragraph2.copyWith(
                        color: context.appColors.greyscale75,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          AppFormatters.money(total),
                          style: context.textStyles.title1.copyWith(
                            color: context.appColors.greyscale100,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 20.r,
                          color: context.appColors.greyscale100,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: _BarButton(
                text: buttonText,
                onPressed: onPressed,
                isLoading: isLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const _BarButton({
    required this.text,
    required this.onPressed,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      child: ElevatedButton(
        onPressed: isLoading ? () {} : onPressed,
        style: ElevatedButton.styleFrom(minimumSize: Size.zero, elevation: 0),
        child: isLoading
            ? SizedBox.square(
                dimension: 20.r,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(text, style: context.textStyles.title2),
      ),
    );
  }
}

/// Bitta qatorli yuklanish (skeleton) bloki.
class SkeletonBox extends StatefulWidget {
  final double? width;
  final double height;
  final double? radius;

  const SkeletonBox({super.key, this.width, required this.height, this.radius});

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: .4, end: 1.0).animate(_controller),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: context.appColors.greyscale30,
          borderRadius: BorderRadius.circular(widget.radius ?? 12.r),
        ),
      ),
    );
  }
}
