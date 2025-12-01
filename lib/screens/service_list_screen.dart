import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ServiceListScreen extends StatelessWidget {
  const ServiceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Explore the services at UrbanFlow',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Divider(),
                GestureDetector(
                  onTap: () => context.go('/homescreen/profilescreen'),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Center(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 35,
                            child: Icon(
                              Icons.person,
                              size: 35,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                            ),
                            child: Text(
                              'Profile',
                              style: Theme.of(context).textTheme.headlineLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Divider(),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      GestureDetector(
                        onTap: () => context.push('/homescreen/hotels'),
                        child: ServiceTile(
                          title: 'Hotels',
                          iconData: Icons.hotel,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => context.push('/homescreen/attractions'),
                        child: ServiceTile(
                          title: 'Attractions',
                          iconData: Icons.attractions,
                        ),
                      ),
                      ServiceTile(
                        title: 'Public Transpost',
                        iconData: Icons.directions_bus,
                      ),
                      GestureDetector(
                        onTap: () => context.push('/homescreen/jobs'),
                        child: ServiceTile(title: 'Jobs', iconData: Icons.work),
                      ),
                      ServiceTile(
                        title: 'Translate',
                        iconData: Icons.translate,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  const ServiceTile({super.key, required this.title, required this.iconData});
  final String title;
  final IconData? iconData;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(iconData),
      iconColor: Theme.of(context).colorScheme.secondary,
      title: Text(title),
      titleTextStyle: Theme.of(context).textTheme.titleSmall,
    );
  }
}
