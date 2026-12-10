import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle('Privacy Policy'),

            _buildInfo('Effective Date', '20 August 2026'),
            _buildInfo('Last Updated', '22 August 2026'),

            const SizedBox(height: 24),

            _buildSection(
              '1. Introduction',
              [
                'Welcome to QXL Madrasa and QXL Madrasa Tutor.',
                'This Privacy Policy explains how QXL Academy LLP collects, uses, stores, protects, and deletes information in connection with the applications and related services.',
              ],
            ),

            _buildAppCard(
              title: 'Student / Parent Application',
              items: [
                'App Name: QXL Madrasa',
                'Package Name: com.qxlmadrasa.qxlacademy',
              ],
            ),

            _buildAppCard(
              title: 'Tutor Application',
              items: [
                'App Name: QXL Madrasa Tutor',
                'Package Name: com.qxlmadrasatutor.qxlacademy',
              ],
            ),

            _buildSection(
              '2. Who We Are',
              [
                'The mobile applications and associated technology platform are developed and operated by QXL Academy LLP.',
                'QXL Academy LLP provides the technology platform used by participating institutes to conduct and manage online courses, including online madrasa classes.',
              ],
            ),

            _buildSection(
              '3. Information We Collect',
              [
                'We collect information that is reasonably necessary to provide and operate the online madrasa and course-management services.',
              ],
            ),

            _buildBulletSection(
              '3.1 Account and Identity Information',
              [
                'Name',
                'Username or login ID',
                'Password or authentication information',
                'Mobile phone number',
                'Email address, where provided',
                'User role',
                'Institute or organization associated with the user',
                'Student or tutor identification information',
                'Other information necessary for account administration',
              ],
            ),

            _buildBulletSection(
              '3.2 Student and Course Information',
              [
                'Student name and profile information',
                'Institute information',
                'Course information',
                'Classroom information',
                'Admission and enrollment information',
                'Class schedules',
                'Session attendance',
                'Academic progress and course-related information',
                'Syllabus and lesson information',
                'Session information',
              ],
            ),

            _buildBulletSection(
              '3.3 Tutor Information',
              [
                'Tutor name and profile information',
                'Institute affiliation',
                'Assigned courses and classrooms',
                'Session schedules',
                'Tutor availability',
                'Sessions conducted',
                'Course-related administrative information',
              ],
            ),

            _buildBulletSection(
              '3.4 Technical and Device Information',
              [
                'IP address',
                'Device type and operating system',
                'Application version',
                'Basic technical logs',
                'Authentication and session information',
                'Error or diagnostic information, where applicable',
              ],
            ),

            _buildBulletSection(
              '4. How Information Is Collected',
              [
                'Registration or sign-up through the participating institute.',
                'Registration or account creation through supported QXL Academy services.',
                'Admission or enrollment by an affiliated institute.',
                'Information entered by authorized institute administrators.',
                'Information entered by parents, guardians, students, tutors, or other authorized users.',
                'Use of the QXL Academy web application.',
                'Use of the QXL Madrasa and QXL Madrasa Tutor mobile applications.',
                'Normal technical operation of the Services.',
              ],
            ),

            _buildBulletSection(
              '5. How Information Is Used',
              [
                'Creating and maintaining user accounts',
                'Authenticating users',
                'Providing access to courses and classrooms',
                'Managing student admissions and enrollments',
                'Managing tutors and tutor assignments',
                'Providing class schedules',
                'Providing syllabus and lesson information',
                'Recording attendance and session information',
                'Maintaining academic and course-related records',
                'Communicating course and session information',
                'Providing notifications',
                'Operating and maintaining the applications',
                'Providing customer and technical support',
                'Protecting the security and integrity of the Services',
                'Detecting and preventing unauthorized access, abuse, or fraud',
                'Troubleshooting technical problems',
                'Maintaining necessary operational records',
                'Complying with applicable legal obligations',
              ],
            ),

            _buildSection(
              '6. No Sale of Personal Information',
              [
                'We do not sell, rent, or trade users\' personal information to third parties for advertising or marketing purposes.',
                'We do not provide users\' login credentials, profile information, student information, tutor information, or course-related information to unrelated websites or organizations for their independent marketing purposes.',
              ],
            ),

            _buildBulletSection(
              '7. Sharing of Information',
              [
                'Information may be accessible to the institute with which a student, parent/guardian, or tutor is associated.',
                'We may use trusted infrastructure, hosting, security, communication, notification, or other technical service providers to operate the Services.',
                'We may disclose information when required by applicable law or legal process.',
                'We may disclose information to protect the rights, safety, or property of users or QXL Academy LLP.',
                'We may disclose information to investigate suspected fraud, abuse, or security incidents.',
              ],
            ),

            _buildSection(
              '8. Passwords and Authentication Information',
              [
                'Users may receive or create usernames and passwords for accessing the Services.',
                'Passwords are intended solely for authentication and access to the user\'s account and should not be shared with other persons.',
                'We use reasonable technical and organizational safeguards to protect authentication information.',
              ],
            ),

            _buildSection(
              '9. Student and Minor Users',
              [
                'The QXL Madrasa Services may be used for the education of students who may be minors.',
                'Where a student is a minor, the student\'s information may be provided or managed by a parent, guardian, or authorized educational institute for the purpose of providing and administering educational services.',
                'We do not knowingly use student information for behavioral advertising or sell student information to third parties.',
                'Parents or guardians may contact QXL Academy LLP regarding information associated with a student\'s account or request deletion of the applicable account, subject to applicable legal and legitimate record-retention requirements.',
              ],
            ),

            _buildSection(
              '10. Course Withdrawal',
              [
                'Users may choose to withdraw from a course according to the applicable course and institute procedures.',
                'Withdrawal from a course does not necessarily mean that the user account is immediately deleted.',
              ],
            ),

            _buildSection(
              '11. Account Deletion',
              [
                'Users have the right to request deletion of their QXL Academy user account.',
                'Both mobile applications provide an account deletion facility within the authenticated user account.',
                'Users can request account deletion after signing in to their user account on www.qxlacademy.net.',
                'Upon a valid account deletion request, QXL Academy LLP will delete or permanently remove personal information associated with the account that we are not required or permitted to retain for legitimate purposes.',
                'Some information may need to be retained for a limited period where required by applicable law, legitimate security purposes, fraud prevention, dispute resolution, accounting, or other legally permitted purposes.',
              ],
            ),

            _buildBulletSection(
              '12. Data Retention',
              [
                'Provide the Services',
                'Administer courses',
                'Maintain educational and operational records',
                'Protect the security of the Services',
                'Resolve disputes',
                'Prevent fraud or abuse',
                'Comply with legal obligations',
                'Fulfill other legitimate operational requirements',
              ],
            ),

            _buildSection(
              '13. Data Security',
              [
                'We take reasonable technical and organizational measures to protect personal information against unauthorized access, alteration, disclosure, loss, misuse, or destruction.',
                'No method of transmitting or storing information over the Internet can be guaranteed to be completely secure.',
              ],
            ),

            _buildBulletSection(
              'Security Measures',
              [
                'Access controls',
                'Authentication mechanisms',
                'Secure communications',
                'Server and application security controls',
                'Role-based access to information',
                'Monitoring and logging where appropriate',
                'Reasonable measures to protect stored information',
              ],
            ),

            _buildSection(
              '14. Data Transmission',
              [
                'Information transmitted between the mobile applications and our backend services may be transmitted over secured communication channels where supported by the Services.',
              ],
            ),

            _buildBulletSection(
              '15. Notifications',
              [
                'Upcoming or scheduled sessions',
                'Changes to sessions',
                'Course-related information',
                'Attendance or class-related notifications',
                'Administrative messages',
                'Other information necessary for operating the course',
              ],
            ),

            _buildSection(
              '16. Third-Party Services and SDKs',
              [
                'The applications may use third-party technical services or software libraries when necessary to operate specific features, such as hosting, push notifications, security, crash reporting, or other technical functionality.',
                'Where third-party services process user information, we seek to use them only for legitimate purposes connected with providing the Services.',
              ],
            ),

            _buildSection(
              '17. Cookies and Website Technologies',
              [
                'The QXL Academy web application may use cookies, sessions, or similar technologies necessary for login, authentication, security, user preferences, session management, and normal operation of the web application.',
              ],
            ),

            _buildBulletSection(
              '18. User Rights and Choices',
              [
                'Request correction of inaccurate account information',
                'Withdraw from a course according to applicable course procedures',
                'Request deletion of their QXL Academy user account',
                'Request information about how their personal information is handled',
                'Contact QXL Academy LLP regarding privacy-related concerns',
              ],
            ),

            _buildSection(
              '19. Changes to User Information',
              [
                'If a user believes that information associated with their account is incorrect or requires updating, they may use the available account-management facilities or contact the relevant institute or QXL Academy LLP.',
                'We may verify the identity of the requester before making changes to account information.',
              ],
            ),

            _buildSection(
              '20. Changes to This Privacy Policy',
              [
                'We may update this Privacy Policy from time to time to reflect changes in our Services, technology, legal requirements, or data practices.',
                'When we make material changes, we may update the "Last Updated" date at the beginning of this Privacy Policy and, where appropriate, provide additional notice through the Services.',
                'Users are encouraged to periodically review this Privacy Policy.',
              ],
            ),

            _buildSection(
              '21. Contact Us',
              [
                'QXL Academy LLP',
                'QXL Academy Platform: qxlacademy.net',
                'Institute Website: qxlonlinemadrasa.com',
                'Privacy Email: mail@qxlacademy.com',
              ],
            ),

            _buildSection(
              '22. Application Identification',
              [
                'QXL Madrasa',
                'Package Name: com.qxlmadrasa.qxlacademy',
                '',
                'QXL Madrasa Tutor',
                'Package Name: com.qxlmadrasatutor.qxlacademy',
                '',
                'The applications and their backend services operate through the QXL Academy platform: www.qxlacademy.net',
                'The participating institute website is: www.qxlonlinemadrasa.com',
              ],
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                '© QXL Academy LLP',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title: ',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildSection(
    String title,
    List<String> paragraphs,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              color: Colors.black,
              fontWeight: FontWeight.bold
            ),
          ),
          const SizedBox(height: 10),
          ...paragraphs.map(
            (text) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.55,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletSection(
    String title,
    List<String> items,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppCard({
    required String title,
    required List<String> items,
  }) {
    return Builder(
      builder: (context) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              ...items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(item),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}