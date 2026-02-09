import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedTab = 'Interior';
  File? selectedImage;
  String? selectedRoomType;
  String? selectedRoomStyle;
  List<Color>? selectedColorPalette;
  bool isGenerating = false;
  final ImagePicker _picker = ImagePicker();

  // Room Types Data
  final List<Map<String, dynamic>> roomTypes = [
    {'id': 1, 'name': 'Living Room', 'icon': '🛋️'},
    {'id': 2, 'name': 'Kitchen', 'icon': '👨‍🍳'},
    {'id': 3, 'name': 'Dining Room', 'icon': '🍽️'},
    {'id': 4, 'name': 'Bedroom', 'icon': '🛏️'},
    {'id': 5, 'name': 'Bathroom', 'icon': '🛁'},
    {'id': 6, 'name': 'Home Office', 'icon': '💼'},
    {'id': 7, 'name': 'Study Room', 'icon': '📚'},
    {'id': 8, 'name': 'Coffee Shop', 'icon': '☕'},
    {'id': 9, 'name': 'Toilet', 'icon': '🚽'},
    {'id': 10, 'name': 'Attic', 'icon': '🏠'},
  ];

  // Room Styles Data
  final List<Map<String, dynamic>> roomStyles = [
    {'id': 1, 'name': 'Modern', 'isPremium': false},
    {'id': 2, 'name': 'Contemporary', 'isPremium': false},
    {'id': 3, 'name': 'Traditional', 'isPremium': false},
    {'id': 4, 'name': 'Scandinavian', 'isPremium': false},
    {'id': 5, 'name': 'Mediterranean', 'isPremium': false},
    {'id': 6, 'name': 'Minimalist', 'isPremium': false},
    {'id': 7, 'name': 'Transitional', 'isPremium': true},
    {'id': 8, 'name': 'Industrial', 'isPremium': true},
    {'id': 9, 'name': 'Bohemian', 'isPremium': true},
    {'id': 10, 'name': 'Rustic', 'isPremium': true},
    {'id': 11, 'name': 'Mid-Century', 'isPremium': true},
    {'id': 12, 'name': 'Farmhouse', 'isPremium': true},
  ];

  // Color Palettes
  final List<Map<String, dynamic>> colorPalettes = [
    {
      'id': 1,
      'colors': [
        const Color(0xFFB8A590),
        const Color(0xFF6B705C),
        const Color(0xFF8B6F47),
        const Color(0xFF4A3F35),
        const Color(0xFF9F8170),
      ],
      'isDefault': true,
    },
    {
      'id': 2,
      'colors': [
        const Color(0xFFC9B896),
        const Color(0xFF4A5D3F),
        const Color(0xFFD4A5A5),
        const Color(0xFFB8B8B8),
        const Color(0xFF2C3E50),
      ],
      'isDefault': false,
    },
    {
      'id': 3,
      'colors': [
        const Color(0xFFE8B4B4),
        const Color(0xFF8B9475),
        const Color(0xFF8B1A1A),
        const Color(0xFFF4C542),
        const Color(0xFF5F8A8B),
      ],
      'isDefault': false,
    },
    {
      'id': 4,
      'colors': [
        const Color(0xFFD3D3D3),
        const Color(0xFF6B8E6B),
        const Color(0xFF8B6914),
        const Color(0xFF6B8E23),
        const Color(0xFFD2A679),
      ],
      'isDefault': false,
    },
    {
      'id': 5,
      'colors': [
        const Color(0xFFE8C547),
        const Color(0xFF9B5B6C),
        const Color(0xFFA0CED9),
        const Color(0xFFD2A679),
        const Color(0xFF4A4A4A),
      ],
      'isDefault': false,
    },
    {
      'id': 6,
      'colors': [
        const Color(0xFF4A4A4A),
        const Color(0xFFC97132),
        const Color(0xFFC8A882),
        const Color(0xFFE8DCC4),
        const Color(0xFF6B7D5D),
      ],
      'isDefault': false,
    },
  ];

  // Image Picker Functions
  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
        });
      }
    } catch (e) {
      _showErrorDialog('Failed to pick image from gallery');
    }
  }

  Future<void> _takePhotoWithCamera() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (photo != null) {
        setState(() {
          selectedImage = File(photo.path);
        });
      }
    } catch (e) {
      _showErrorDialog('Failed to take photo with camera');
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Select Media from',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.camera_alt, color: Color(0xFFC9A875)),
                  title: const Text('Take Photo from Camera'),
                  onTap: () {
                    Navigator.pop(context);
                    _takePhotoWithCamera();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library, color: Color(0xFFC9A875)),
                  title: const Text('Choose from Gallery'),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImageFromGallery();
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showRoomTypeModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return RoomTypeModal(
          roomTypes: roomTypes,
          selectedRoomType: selectedRoomType,
          onSelect: (String roomType) {
            setState(() {
              selectedRoomType = roomType;
            });
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void _showRoomStyleModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return RoomStyleModal(
          roomStyles: roomStyles,
          selectedRoomStyle: selectedRoomStyle,
          onSelect: (String roomStyle, bool isPremium) {
            if (isPremium) {
              _showPremiumDialog();
            } else {
              setState(() {
                selectedRoomStyle = roomStyle;
              });
              Navigator.pop(context);
            }
          },
        );
      },
    );
  }

  void _showColorStyleModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return ColorStyleModal(
          colorPalettes: colorPalettes,
          selectedColorPalette: selectedColorPalette,
          onSelect: (List<Color> colors) {
            setState(() {
              selectedColorPalette = colors;
            });
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void _showPremiumDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF5E6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.workspace_premium,
                    size: 40,
                    color: Color(0xFFC9A875),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Premium Style',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Upgrade to premium for unlimited credits and unlock all styles.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Navigate to premium subscription page
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Upgrade',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Maybe Later',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFFC9A875),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _handleGenerate() async {
    if (selectedImage == null || selectedRoomType == null || selectedRoomStyle == null) {
      _showErrorDialog('Please select an image, room type, and room style');
      return;
    }

    setState(() {
      isGenerating = true;
    });

    // TODO: Connect to your API here
    // Example API call structure:
    /*
    try {
      var request = http.MultipartRequest('POST', Uri.parse('YOUR_API_ENDPOINT'));
      request.files.add(await http.MultipartFile.fromPath('image', selectedImage!.path));
      request.fields['roomType'] = selectedRoomType!;
      request.fields['roomStyle'] = selectedRoomStyle!;
      request.fields['designType'] = selectedTab;
      if (selectedColorPalette != null) {
        request.fields['colorStyle'] = jsonEncode(
          selectedColorPalette!.map((c) => '#${c.value.toRadixString(16).substring(2)}').toList()
        );
      }

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var result = jsonDecode(responseData);

      // Navigate to results
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(
            originalImage: selectedImage!,
            generatedImageUrl: result['generatedImageUrl'],
            roomType: selectedRoomType!,
            roomStyle: selectedRoomStyle!,
            colorPalette: selectedColorPalette,
          ),
        ),
      );
    } catch (e) {
      _showErrorDialog('Failed to generate design');
    }
    */

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isGenerating = false;
    });

    if (mounted) {
      Navigator.pushNamed(
        context,
        '/results',
        arguments: {
          'originalImage': selectedImage,
          'roomType': selectedRoomType,
          'roomStyle': selectedRoomStyle,
          'colorPalette': selectedColorPalette,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // Tab Selection
                    _buildTabSelection(),

                    const SizedBox(height: 20),
                    // Upload Section
                    _buildUploadSection(),

                    const SizedBox(height: 20),
                    // Room Type and Style Selection
                    _buildSelectionRow(),

                    const SizedBox(height: 20),
                    // Color Style Selection
                    _buildColorStyleSelection(),

                    const SizedBox(height: 20),
                    // Generate Button
                    _buildGenerateButton(),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            // Bottom Navigation
            _buildBottomNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Credits Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF5E6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Text('💎', style: TextStyle(fontSize: 16)),
                SizedBox(width: 4),
                Text(
                  '10',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
              ],
            ),
          ),

          // Title
          const Text(
            'Decorify',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
              letterSpacing: 0.5,
            ),
          ),

          // PRO Button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFC9A875),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'PRO',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabSelection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedTab = 'Interior'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedTab == 'Interior'
                      ? const Color(0xFFC9A875)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Interior',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: selectedTab == 'Interior'
                        ? Colors.white
                        : const Color(0xFF666666),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedTab = 'Exterior'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedTab == 'Exterior'
                      ? const Color(0xFFC9A875)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Exterior',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: selectedTab == 'Exterior'
                        ? Colors.white
                        : const Color(0xFF666666),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: selectedImage != null
          ? _buildImagePreview()
          : _buildUploadCard(),
    );
  }

  Widget _buildImagePreview() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              selectedImage!,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 15,
            right: 15,
            child: GestureDetector(
              onTap: () => setState(() => selectedImage = null),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadCard() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Circle Images (Placeholder)
          SizedBox(
            height: 200,
            child: Stack(
              children: [
                _buildCircleImage(20, 20),
                _buildCircleImage(0, 100),
                _buildCircleImage(30, 180),
                _buildCircleImage(100, 40),
                _buildCircleImage(80, 250),
                _buildCircleImage(150, 120),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Start Your Dream',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Take or upload a photo and start designing.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF999999),
            ),
          ),
          const SizedBox(height: 25),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: ElevatedButton(
              onPressed: _showImageSourceDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                '+ Add Photo',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleImage(double top, double left) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
        ),
      ),
    );
  }

  Widget _buildSelectionRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: _showRoomTypeModal,
              child: _buildSelectionCard(
                icon: Icons.apps,
                title: 'Room Type',
                subtitle: selectedRoomType ?? 'Pick type',
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: GestureDetector(
              onTap: _showRoomStyleModal,
              child: _buildSelectionCard(
                icon: Icons.palette,
                title: 'Room Style',
                subtitle: selectedRoomStyle ?? 'Pick style',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0xFFFFF5E6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: const Color(0xFFC9A875),
              size: 24,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorStyleSelection() {
    return GestureDetector(
      onTap: _showColorStyleModal,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Color Style',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF333333),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '(Optional)',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF999999),
                    ),
                  ),
                ],
              ),
            ),
            if (selectedColorPalette != null) ...[
              Row(
                children: selectedColorPalette!
                    .map((color) => Container(
                  width: 28,
                  height: 28,
                  margin: const EdgeInsets.only(left: 8),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ))
                    .toList(),
              ),
              const SizedBox(width: 10),
            ],
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF999999),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerateButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: ElevatedButton(
        onPressed: isGenerating ? null : _handleGenerate,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: isGenerating
            ? const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 2,
          ),
        )
            : const Text(
          'Generate',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey[200]!, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.auto_awesome, 'Generate', true),
              _buildNavItem(Icons.explore, 'Explore', false),
              _buildNavItem(Icons.grid_view, 'My Boards', false),
              _buildNavItem(Icons.person, 'Account', false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 24,
          color: isActive ? const Color(0xFFC9A875) : const Color(0xFF999999),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: isActive ? const Color(0xFFC9A875) : const Color(0xFF999999),
          ),
        ),
      ],
    );
  }
}

// Room Type Modal Widget
class RoomTypeModal extends StatelessWidget {
  final List<Map<String, dynamic>> roomTypes;
  final String? selectedRoomType;
  final Function(String) onSelect;

  const RoomTypeModal({
    Key? key,
    required this.roomTypes,
    required this.selectedRoomType,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 28),
                ),
                const Text(
                  'Select Room Type',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          const Divider(height: 1),

          // Room Types List
          Expanded(
            child: ListView.builder(
              itemCount: roomTypes.length,
              itemBuilder: (context, index) {
                final room = roomTypes[index];
                final isSelected = selectedRoomType == room['name'];
                return InkWell(
                  onTap: () => onSelect(room['name']),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey[200]!,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFF5E6),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              room['icon'],
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Text(
                            room['name'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check,
                            color: Color(0xFFC9A875),
                            size: 24,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // OK Button
          Container(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Room Style Modal Widget
class RoomStyleModal extends StatelessWidget {
  final List<Map<String, dynamic>> roomStyles;
  final String? selectedRoomStyle;
  final Function(String, bool) onSelect;

  const RoomStyleModal({
    Key? key,
    required this.roomStyles,
    required this.selectedRoomStyle,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 28),
                ),
                const Text(
                  'Select Room Style',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          const Divider(height: 1),

          // Styles Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),
              itemCount: roomStyles.length,
              itemBuilder: (context, index) {
                final style = roomStyles[index];
                final isSelected = selectedRoomStyle == style['name'];
                final isPremium = style['isPremium'] as bool;

                return GestureDetector(
                  onTap: () => onSelect(style['name'], isPremium),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          if (isPremium)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF59E0B),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.workspace_premium,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          if (isSelected)
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFC9A875).withOpacity(0.8),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        style['name'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // OK Button
          Container(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Color Style Modal Widget
// Color Style Modal Widget
class ColorStyleModal extends StatelessWidget {
  final List<Map<String, dynamic>> colorPalettes;
  final List<Color>? selectedColorPalette;
  final Function(List<Color>) onSelect;

  const ColorStyleModal({
    Key? key,
    required this.colorPalettes,
    required this.selectedColorPalette,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 28),
                ),
                const Text(
                  'Select Color Style',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          const Divider(height: 1),

          // Color Palettes List
          Expanded(
            child: ListView.builder(
              itemCount: colorPalettes.length,
              itemBuilder: (context, index) {
                final palette = colorPalettes[index];
                final colors = palette['colors'] as List<Color>;
                final isDefault = palette['isDefault'] as bool;

                return GestureDetector(
                  onTap: () => onSelect(colors),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isDefault
                            ? const Color(0xFFC9A875)
                            : Colors.grey[300]!,
                        width: isDefault ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      color: isDefault
                          ? const Color(0xFFFFF5E6).withOpacity(0.3)
                          : Colors.transparent,
                    ),
                    child: Row(
                      children: colors
                          .map((color) => Expanded(
                        child: Container(
                          height: 50,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ))
                          .toList(),
                    ),
                  ),
                );
              },
            ),
          ),

          // OK Button
          Container(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC9A875), Color(0xFFA67C52)],
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}