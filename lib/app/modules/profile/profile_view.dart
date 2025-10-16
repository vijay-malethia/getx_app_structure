import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        actions: [
          Obx(() => IconButton(
            onPressed: controller.isEditing.value
                ? controller.updateProfile
                : controller.toggleEditing,
            icon: Icon(controller.isEditing.value ? Icons.save : Icons.edit),
          )),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 20),
            // Profile Image
            Stack(
              children: [
                Obx(() => CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: controller.profileImage.value.isNotEmpty
                      ? NetworkImage(controller.profileImage.value)
                      : null,
                  child: controller.profileImage.value.isEmpty
                      ? Icon(Icons.person, size: 60, color: Colors.grey[600])
                      : null,
                )),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: controller.changeProfileImage,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Theme.of(context).primaryColor,
                      child: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            
            // Profile Information Cards
            _buildInfoCard(
              context,
              'Personal Information',
              [
                _buildInfoTile(
                  context,
                  Icons.person,
                  'Name',
                  controller.currentUser?.name ?? 'N/A',
                ),
                _buildInfoTile(
                  context,
                  Icons.email,
                  'Email',
                  controller.currentUser?.email ?? 'N/A',
                ),
                _buildInfoTile(
                  context,
                  Icons.calendar_today,
                  'Member Since',
                  controller.currentUser?.createdAt.toString().split(' ')[0] ?? 'N/A',
                ),
              ],
            ),
            
            SizedBox(height: 16),
            
            _buildInfoCard(
              context,
              'Statistics',
              [
                _buildStatTile(context, 'Total Posts', '42'),
                _buildStatTile(context, 'Followers', '1.2K'),
                _buildStatTile(context, 'Following', '234'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(BuildContext context, IconData icon, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).primaryColor),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatTile(BuildContext context, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyLarge),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
