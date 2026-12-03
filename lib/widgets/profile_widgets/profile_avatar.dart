import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../app_accents.dart';
import '../../providers/message_provider.dart';
import '../../providers/user_provider.dart';

class ProfileAvatarHeader extends ConsumerStatefulWidget {
  final String name;
  final String phone;

  const ProfileAvatarHeader({
    super.key,
    required this.name,
    required this.phone,
  });

  @override
  ConsumerState<ProfileAvatarHeader> createState() =>
      _ProfileAvatarHeaderState();
}

class _ProfileAvatarHeaderState extends ConsumerState<ProfileAvatarHeader> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (pickedFile == null) return;

      final bytes = await pickedFile.readAsBytes();
      await saveProfilePicture(ref, bytes);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memuat foto: $e')),
      );
    }
  }

  Future<void> _removeAvatar() async {
    try {
      await saveProfilePicture(ref, null);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menghapus foto: $e')),
      );
    }
  }

  void _showImageSourceOptions(bool hasPhoto) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take from Camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              if (hasPhoto)
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: const Text(
                    'Delete profile photo',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _removeAvatar();
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final myPhone = ref.watch(currentUserProvider);
    final avatarBytes = ref.watch(profilePictureProvider(myPhone)).value;
    final hasPhoto = avatarBytes != null;

    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _showImageSourceOptions(hasPhoto),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.buttonSecondaryColor,
                  backgroundImage:
                      avatarBytes != null ? MemoryImage(avatarBytes) : null,
                  child: !hasPhoto
                      ? Icon(
                          Icons.person,
                          size: 55,
                          color: AppColors.mainColor,
                        )
                      : null,
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.mainColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.mainColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.phone,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.mainColor,
            ),
          ),
        ],
      ),
    );
  }
}
