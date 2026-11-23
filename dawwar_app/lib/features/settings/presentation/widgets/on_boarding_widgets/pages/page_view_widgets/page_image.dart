part of 'page_view_builder.dart';

class PageImage extends StatelessWidget {
  final ImageProvider image;
  final bool addOverlay;
  final Widget? child;

  const PageImage({
    super.key,
    required this.image,
    this.addOverlay = true,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: AspectRatio(
        aspectRatio: 1.05,
        child: Container(
          clipBehavior: .antiAlias,
          decoration: ShapeDecoration(
            shape: RoundedSuperellipseBorder(
              borderRadius: .circular(AppRadius.r24),
            ),
            image: DecorationImage(fit: .cover, image: image),
          ),
          child: Stack(
            fit: .expand,
            children: [
              ?addOverlay
                  ? DecoratedBox(
                      decoration: ShapeDecoration(
                        shape: RoundedSuperellipseBorder(
                          side: .new(color: context.borderColors.normal),
                          borderRadius: .circular(AppRadius.r24),
                        ),
                        gradient: const LinearGradient(
                          begin: .topCenter,
                          end: .bottomCenter,
                          colors: [Color(0x00121212), Color(0xFF121212)],
                        ),
                      ),
                    )
                  : null,
              ?child,
            ],
          ),
        ),
      ),
    );
  }
}