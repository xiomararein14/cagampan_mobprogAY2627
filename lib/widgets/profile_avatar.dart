import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  final String? imagePath;
  final double radius;

  const ProfileAvatar({super.key, this.imagePath, this.radius = 18});

  @override
  Widget build(BuildContext context) {
    final String path = imagePath?.trim() ?? '';

    return CircleAvatar(
      radius: radius,
      child: ClipOval(
        child: path.isEmpty
            ? _fallbackIcon()
            : path.startsWith('http://') || path.startsWith('https://')
            ? Image.network(
                path,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _fallbackIcon();
                },
              )
            : Image.asset(
                path,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _fallbackIcon();
                },
              ),
      ),
    );
  }

  Widget _fallbackIcon() {
    return Icon(Icons.person, size: radius, color: Colors.grey);
  }
}
