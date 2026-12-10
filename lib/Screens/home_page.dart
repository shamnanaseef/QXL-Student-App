import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Providers/auth_Provider.dart';
import 'package:qxlstudent/Providers/dashboard_provider.dart';
import 'package:qxlstudent/Widgets/childchoose_card.dart';
import 'package:qxlstudent/constants/textstyle.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    final parentName = authState.maybeWhen(
      data: (data) => data?.user.name ?? "Guest",
      orElse: () => "Guest",
    );
    return Scaffold(
      body: RefreshIndicator(
          onRefresh: () async {
           
            await ref.read(dashboardProvider).fetchDashboardData();
          },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            
            children: [
              Container(
                height: 186,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: appColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30.0),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 60),
        
                  child: ListTile(
                    title: Text('Hello, ', style: Textstyle.appBarSubTitle),
                    subtitle: Text(parentName, style: Textstyle.appBarTitle),
                    leading: CircleAvatar(
                      radius: 27,
                      backgroundColor: Colors.black,
                      child: CircleAvatar(
                        radius: 26, // Image radius
                        backgroundImage: AssetImage('assets/images/download.png'),
                      ),
                    ),
                    trailing: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: PopupMenuButton<String>(
                        icon: const Icon(
                          Icons.more_vert_outlined,
                          color: Colors.white,
                        ),
                         onSelected: (value) {
                                // Future menu actions will be added here
                              },
                        
                        itemBuilder:
                            (context) => const [
                              // More items will be added
                            ],
                      ),
                    ),
                  ),
                ),
              ),
        
              const SizedBox(height: 20),
              Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEAF3FF),
            Color(0xFFD6E4FF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          /// LEFT CONTENT
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Better Learning\nfor better results",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                   "Learning made simple for every student",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                const Spacer(),
               
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2a275b), Color(0xFF0066FF)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    "GET STARTED",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          ),

          /// RIGHT IMAGE
          Expanded(
            flex: 1,
            child: Image.asset(
              'assets/images/amico.png', // add your illustration here
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    ),
  

              const SizedBox(height: 10),
              Center(
                child: Text(
                  "Choose Child",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: ChildchooseCard(),
              ),
        
              // const SizedBox(height: 20,),
              // Text("Course Details",style: Theme.of(context).textTheme.bodyMedium,),
              // EnrolledCourseList(),
            ],
          ),
        ),
      ),
    );
  }
}
