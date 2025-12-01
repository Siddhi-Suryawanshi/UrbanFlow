import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:urbanflow/authentication/auth_states.dart';
import 'package:urbanflow/screens/home_screen.dart';
import 'package:urbanflow/screens/login_screen.dart';
import 'package:urbanflow/screens/signup_screen.dart';
import "package:urbanflow/screens/service_list_screen.dart";
import 'package:urbanflow/screens/translation/camera_screen.dart';
import 'package:urbanflow/screens/profile_screen.dart';
import 'package:urbanflow/screens/hotels/hotels_screen.dart';
import 'package:urbanflow/screens/hotels/search_results.dart';
import 'package:urbanflow/screens/hotels/detailed_screen.dart';
import 'package:urbanflow/screens/Jobs/job_screen.dart';
import 'package:urbanflow/screens/Jobs/job_result_screen.dart';
import 'package:urbanflow/screens/Jobs/job_details_screen.dart';
import 'package:urbanflow/screens/attractions/attractions_screen.dart';
import 'package:urbanflow/screens/attractions/detailed_screen.dart';
import 'package:urbanflow/screens/attractions/search_results.dart';

//import 'package:urbanflow/screens/homescreen.dart';

final router = GoRouter(
  initialLocation: "/homescreen",
  routes: [
    GoRoute(path: '/', builder: (context, state) => Homescreen()),
    GoRoute(
      path: '/homescreen',
      pageBuilder: (context, state) {
        return const MaterialPage(child: Homescreen());
      },
      routes: [
        GoRoute(
          path: '/servicelistscreen',
          pageBuilder: (context, state) {
            return MaterialPage(child: ServiceListScreen());
          },
        ),
        GoRoute(
          path: '/camera',
          pageBuilder: (context, state) {
            return MaterialPage(child: CameraScreen());
          },
        ),
        GoRoute(
          path: '/profilescreen',
          pageBuilder: (context, state) {
            return MaterialPage(child: ProfileScreen());
          },
        ),
        GoRoute(
          path: '/hotels',
          pageBuilder: (context, state) {
            return MaterialPage(child: HotelsScreen());
          },
          routes: [
            GoRoute(
              path: '/search_results/:hotel_name',
              pageBuilder: (context, state) {
                final name = state.pathParameters['hotel_name']!;
                return MaterialPage(child: HotelSearchResults(hotelName: name));
              },
            ),
            GoRoute(
              path: '/detailed_screen/:doc_id',
              pageBuilder: (context, state) {
                final id = state.pathParameters['doc_id']!;
                return MaterialPage(child: HotelDetailedScreen(docId: id));
              },
            ),
          ],
        ),

        GoRoute(
          path: '/Jobs',
          pageBuilder: (context, state) {
            return MaterialPage(child: JobScreen());
          },
          routes: [
            GoRoute(
              path: '/job_result_screen/:category',
              pageBuilder: (context, state) {
                final name = state.pathParameters['category']!;
                return MaterialPage(child: JobSearchResult(category: name));
              },
            ),
            GoRoute(
              path: '/job_details_screen/:jobId',
              pageBuilder: (context, state) {
                final jobId = state.pathParameters['jobId']!;
                return MaterialPage(child: JobDetailScreen(jobId: jobId));
              },
            ),
          ],
        ),
        GoRoute(
          path: '/attractions',
          pageBuilder: (context, state) {
            return MaterialPage(child: AttractionsScreen());
          },
          routes: [
            GoRoute(
              path: '/search_results/:hotel_name',
              pageBuilder: (context, state) {
                final name = state.pathParameters['hotel_name']!;
                return MaterialPage(
                  child: AttractionsSearchResults(attractionName: name),
                );
              },
            ),
            GoRoute(
              path: '/detailed_screen/:doc_id',
              pageBuilder: (context, state) {
                final id = state.pathParameters['doc_id']!;
                return MaterialPage(child: AttractionDetailedScreen(docId: id));
              },
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/loginscreen',
      pageBuilder: (context, state) {
        return MaterialPage(child: LoginScreen());
      },
    ),
    GoRoute(
      path: '/signupscreen',
      pageBuilder: (context, state) {
        return const MaterialPage(child: SignupScreen());
      },
    ),
  ],

  redirect: (context, state) {
    if (!Auth().isSignedIn() && state.matchedLocation == '/signupscreen') {
      return '/signupscreen';
    }
    if (Auth().currentUser == null) {
      return '/loginscreen';
    }
    // if(!Auth().isSignedIn()){
    //   return '/homescreen';
    // }
    return null;
    // else{
    //   if(state.matchedLocation == '/homescreen/servicelistscreen'){
    //     return '/homescreen/servicelistscreen';
    //   }
    //   return '/homescreen';
    // }
    //return '/homescreen';
  },
);
