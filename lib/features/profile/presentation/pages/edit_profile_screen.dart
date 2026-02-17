import 'package:aura_mobile/core/res/theme.dart';
import 'package:aura_mobile/features/profile/presentation/controllers/profile_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _jobController = TextEditingController();
  final _bioController = TextEditingController();
  final _ageController = TextEditingController();

  final ProfileController controller = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    final user = controller.currentUser.value;
    _nameController.text = user.name;
    _jobController.text = user.job;
    _bioController.text = user.bio;
    _ageController.text = user.age.toString();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _jobController.dispose();
    _bioController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    controller.updateProfile(
      name: _nameController.text,
      job: _jobController.text,
      bio: _bioController.text,
      age: int.tryParse(_ageController.text),
    );
    Get.back();
    Get.snackbar(
      'Success',
      'Profile updated successfully',
      backgroundColor: AuraTheme.primaryColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Edit Profile'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: _saveProfile,
              style: TextButton.styleFrom(
                foregroundColor: AuraTheme.primaryColor,
                textStyle:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              child: const Text('Save'),
            ),
          )
        ],
      ),
      body: GetBuilder<ProfileController>(
        builder: (controller) {
          final user = controller.currentUser.value;
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPhotoGrid(controller),
                const Padding(
                  padding: EdgeInsets.only(top: 8.0, bottom: 24.0),
                  child: Center(
                    child: Text(
                      'Hold and drag photos to reorder',
                      style: TextStyle(color: Colors.white38, fontSize: 12),
                    ),
                  ),
                ),
                _buildSectionHeader('About Me'),
                const SizedBox(height: 16),
                _buildModernTextField(
                  controller: _nameController,
                  label: 'Name',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 16),
                _buildModernTextField(
                  controller: _jobController,
                  label: 'Job Title',
                  icon: Icons.work_outline,
                ),
                const SizedBox(height: 16),
                _buildModernTextField(
                  controller: _ageController,
                  label: 'Age',
                  icon: Icons.calendar_today_outlined,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildModernTextField(
                  controller: _bioController,
                  label: 'Bio',
                  icon: Icons.edit_note,
                  maxLines: 4,
                ),
                const SizedBox(height: 40),
                _buildSectionHeader('Interests', subtitle: 'Pick up to 5'),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: controller.availableInterests.map((interest) {
                    final isSelected = user.interests.contains(interest);
                    return _buildCustomChip(
                      label: interest,
                      isSelected: isSelected,
                      onTap: () => controller.toggleInterest(interest),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 40),
                _buildSectionHeader('Desires', subtitle: 'Pick up to 3'),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: controller.availableDesires.map((desire) {
                    final isSelected = user.desires.contains(desire);
                    return _buildCustomChip(
                      label: desire,
                      isSelected: isSelected,
                      onTap: () => controller.toggleDesire(desire),
                      isSecondary: true,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 40),
                _buildSectionHeader('Vitals'),
                const SizedBox(height: 16),
                _buildStatDropdown(
                    'Zodiac', controller.zodiacSigns, user.stats['Zodiac'],
                    (val) {
                  if (val != null) controller.updateStat('Zodiac', val);
                }),
                const SizedBox(height: 80),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhotoGrid(ProfileController controller) {
    final images = controller.currentUser.value.images;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: 6, // Always show 6 slots
      itemBuilder: (context, index) {
        if (index < images.length) {
          // Draggable Image Slot
          return LongPressDraggable<int>(
            data: index,
            feedback: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: 100,
                height: 125,
                child: Opacity(
                  opacity: 0.7,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CachedNetworkImage(
                      imageUrl: images[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            childWhenDragging: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
            ),
            child: DragTarget<int>(
              onWillAcceptWithDetails: (details) => details.data != index,
              onAcceptWithDetails: (details) {
                controller.reorderImages(details.data, index);
              },
              builder: (context, candidateData, rejectedData) {
                final isHighlight = candidateData.isNotEmpty;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: isHighlight
                            ? Border.all(
                                color: AuraTheme.primaryColor, width: 2)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CachedNetworkImage(
                          imageUrl: images[index],
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              Container(color: Colors.white10),
                        ),
                      ),
                    ),
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: GestureDetector(
                        onTap: () => controller.removeImage(index),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AuraTheme.cardColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AuraTheme.backgroundColor, width: 2),
                          ),
                          child: const Icon(Icons.close,
                              size: 14, color: Colors.white70),
                        ),
                      ),
                    ),
                    if (index == 0)
                      Positioned(
                        left: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                              gradient: AuraTheme.auraGradient,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: AuraTheme.primaryColor
                                      .withValues(alpha: 0.3),
                                  blurRadius: 4,
                                )
                              ]),
                          child: const Text('MAIN',
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 0.5)),
                        ),
                      )
                  ],
                );
              },
            ),
          );
        } else {
          // Empty slot / Add button / Drop Target for moving to empty?
          // For now, simpler implementation: Only swap existing.
          // But an empty slot could accept a drop too?
          // Let's make empty slots drop targets as a bonus feature (if we want to allow gaps... but standard is list.
          // So dragging to empty slot should probably fail or just do nothing for now as list is compacted.)

          return GestureDetector(
            onTap: controller.addImage,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  style: BorderStyle.solid,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add,
                      color: AuraTheme.primaryColor, size: 24),
                ),
              ),
            ),
          );
        }
      },
    );
  }

  Widget _buildSectionHeader(String title, {String? subtitle}) {
    return Row(
      textBaseline: TextBaseline.alphabetic,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -0.5,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(width: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white38,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AuraTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white38),
          border: InputBorder.none,
          icon: Icon(icon, color: Colors.white38, size: 20),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }

  Widget _buildCustomChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    bool isSecondary = false,
  }) {
    final activeColor =
        isSecondary ? AuraTheme.secondaryColor : AuraTheme.primaryColor;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    activeColor,
                    activeColor.withValues(alpha: 0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : Colors.white.withValues(alpha: 0.05),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : Colors.white.withValues(alpha: 0.1),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildStatDropdown(String label, List<String> items,
      String? currentValue, Function(String?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: AuraTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentValue,
          hint: Row(
            children: [
              Icon(Icons.stars, color: Colors.white38, size: 20),
              const SizedBox(width: 16),
              Text(label, style: const TextStyle(color: Colors.white38)),
            ],
          ),
          dropdownColor: const Color(0xFF2C2C35), // Slightly lighter than card
          borderRadius: BorderRadius.circular(20),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white38),
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: const TextStyle(color: Colors.white)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
