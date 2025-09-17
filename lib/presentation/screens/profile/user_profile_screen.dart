import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/user_provider.dart';
import '../../widgets/user_profile_card.dart';
import '../../../core/constants/app_constants.dart';

class UserProfileScreen extends ConsumerStatefulWidget {
  final String? userId;

  const UserProfileScreen({super.key, this.userId});

  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  String? _currentUserId;

  @override
  void initState() {
    super.initState();
    _currentUserId = widget.userId ?? '1'; // Default to first user for demo
  }

  @override
  Widget build(BuildContext context) {
    // Watch the user provider
    final userAsync = ref.watch(userByIdProvider(_currentUserId!));

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Refresh the user data
              ref.invalidate(userByIdProvider(_currentUserId!));
            },
          ),
        ],
      ),
      body: userAsync.when(
        data: (user) {
          if (user == null) {
            return const Center(child: Text('User not found'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // User Profile Card
                UserProfileCard(
                  user: user,
                  onEdit: () => _showEditDialog(context, user),
                  onDelete: () => _showDeleteDialog(context, user),
                ),

                const SizedBox(height: AppConstants.defaultPadding),

                // User Statistics
                _buildUserStats(user),

                const SizedBox(height: AppConstants.defaultPadding),

                // User Actions
                _buildUserActions(user),

                const SizedBox(height: AppConstants.defaultPadding),

                // User List Demo
                _buildUserListDemo(),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Error loading user',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(userByIdProvider(_currentUserId!));
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserStats(user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User Statistics',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    Icons.verified_user,
                    'Status',
                    user.isVerified ? 'Verified' : 'Pending',
                    user.isVerified ? Colors.green : Colors.orange,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    Icons.category,
                    'Type',
                    user.userType,
                    const Color(AppConstants.primaryColor),
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    Icons.calendar_today,
                    'Member',
                    '${DateTime.now().difference(user.createdAt).inDays} days',
                    const Color(AppConstants.secondaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildUserActions(user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: AppConstants.defaultPadding,
              runSpacing: AppConstants.defaultPadding,
              children: [
                _buildActionButton(
                  Icons.edit,
                  'Edit Profile',
                  () => _showEditDialog(context, user),
                  const Color(AppConstants.secondaryColor),
                ),
                _buildActionButton(
                  Icons.verified_user,
                  'Verify Account',
                  () => _verifyUser(user),
                  Colors.blue,
                ),
                _buildActionButton(
                  Icons.delete,
                  'Delete Account',
                  () => _showDeleteDialog(context, user),
                  const Color(AppConstants.accentColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    VoidCallback onPressed,
    Color color,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildUserListDemo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Other Users (Demo)',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final usersAsync = ref.watch(usersByTypeProvider('customer'));

                return usersAsync.when(
                  data: (users) => Column(
                    children: users
                        .map(
                          (user) => ListTile(
                            leading: CircleAvatar(
                              backgroundColor: const Color(
                                AppConstants.primaryColor,
                              ),
                              child: Text(
                                user.displayName[0].toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(user.displayName),
                            subtitle: Text(user.email),
                            trailing: Text(
                              user.userType,
                              style: TextStyle(
                                color: _getUserTypeColor(user.userType),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Text('Error: $error'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getUserTypeColor(String userType) {
    switch (userType.toLowerCase()) {
      case 'admin':
        return const Color(AppConstants.accentColor);
      case 'vendor':
        return const Color(AppConstants.primaryColor);
      case 'customer':
        return const Color(AppConstants.secondaryColor);
      default:
        return Colors.grey;
    }
  }

  void _showEditDialog(BuildContext context, user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: const Text('Edit profile functionality would go here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Profile updated!')));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete this account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Account deleted!')));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(AppConstants.accentColor),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _verifyUser(user) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('User verification requested!')),
    );
  }
}
