import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<String> _galleryImages = [
    'assets/fonts/icons/images/lebbb.jpg',
    'assets/fonts/icons/images/lebron.webp',
    'assets/fonts/icons/images/bronny.jpg',
    'assets/fonts/icons/images/lebron.webp',
    'assets/fonts/icons/images/bronny.jpg',
    'assets/fonts/icons/images/lebbb.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

          // Cover Photo
          Container(
            height: 150.h,
            width: double.infinity,
            color: const Color(0xFF6750A4),
            child: const Icon(
              Icons.camera_alt,
              color: Colors.white,
              size: 35,
            ),
          ),

          // Profile Picture
          Transform.translate(
            offset: Offset(0, -45.h),
            child: Column(
              children: [

                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/fonts/icons/images/lebbb.jpg',
                      width: 110.w,
                      height: 110.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: 10.h),

                // Name
                Text(
                  'Kerby Penamante',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 5.h),

                // Username
                Text(
                  '@kerbypenamante',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: 15.h),

                // Bio
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Text(
                    'IT Student | Future Multimedia Specialist\n'
                    'Creating memories and sharing experiences.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.black87,
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                // Profile Statistics
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStat('10', 'Posts'),
                    SizedBox(width: 35.w),
                    _buildStat('500', 'Followers'),
                    SizedBox(width: 35.w),
                    _buildStat('250', 'Following'),
                  ],
                ),

                SizedBox(height: 20.h),

                // Edit Profile Button
                SizedBox(
                  width: 200.w,
                  height: 40.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6750A4),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Edit Profile selected')),
                      );
                    },
                    child: const Text('Edit Profile'),
                  ),
                ),

                SizedBox(height: 20.h),

                const Divider(),

                // My Posts
                Padding(
                  padding: EdgeInsets.all(15.w),
                  child: const Row(
                    children: [
                      Icon(Icons.grid_on, color: Color(0xFF6750A4)),
                      SizedBox(width: 10),
                      Text(
                        'My Posts',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Image Gallery
                GridView.builder(
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.all(5.w),
                  itemCount: _galleryImages.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.asset(
                        _galleryImages[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Statistics Widget
  Widget _buildStat(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
