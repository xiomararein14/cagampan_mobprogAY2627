import 'package:material_ui/material_ui.dart';

class PostImage extends StatelessWidget {
  final String? imagePath;

  const PostImage({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    final String path = imagePath?.trim() ?? '';

    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        width: double.infinity,
        height: 320,
        fit: BoxFit.cover,
        alignment: Alignment.center,
        errorBuilder: (context, error, stackTrace) {
          return _fallbackImage();
        },
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      height: 320,
      fit: BoxFit.cover,
      alignment: Alignment.center,
      errorBuilder: (context, error, stackTrace) {
        return _fallbackImage();
      },
    );
  }

  Widget _fallbackImage() {
    return Container(
      width: double.infinity,
      height: 320,
      color: Colors.grey[200],
      child: const Center(
        child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
      ),
    );
  }
}
