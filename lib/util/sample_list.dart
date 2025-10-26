import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/model/sample.dart';

List<Sample> getSampleList() {
  return [
    Sample(
      'Farahoush Smarthome',
      """A massive flutter application featured in smarthome and works with MQQT protocol. This app has brought tons of challenges in order to create a scalable and effiecient systsem working with many devices at home in the same time. Besides all of its feature, the app contains multiple languages + dark mode""",
      Assets.images.farahoush.path,
      'April 2024',
      'March 2025',
      [
        'Handles Concurrency in a large and scalable system',
        'Focused on writing clean code + clean architecture + design patterns',
        'Has significantly increased the ability to solve complex challenges',
      ],
    ),
    Sample(
      'Shayan Gold Project',
      "This is a massive real world gold shop project wirtten with dart and flutter. The app is written to handle 2 platforms at the same time which Web and Mobile, it handles a complex series of UIs, Responsiveness, Profile ( which also includes chat system ), Customer Club and Blog system all included with SEO system and more",
      Assets.images.shayanGold.path,
      'December 2024',
      'Present',
      [
        'Handles multiple platforms like Flutter Web + IOS + Android',
        'Handles complex product relations',
        'Handles payment system',
      ],
    ),
    Sample(
      'Cinemax',
      """This is a massive movie app written with flutter and dart language. The app is written from scratch and supports pocketbase as backend service to fetch multiple categories of data in the appliction and all of the functionality of the application from fetching data to query in the list of movies and series has been handled with bloc state management.""",
      Assets.images.cinemax.path,
      'February 2024',
      'April 2024',
      [
        'Handles playing video + downloading the trailer',
        'Handles complex relational databases',
        'Handles multiple languages + themes',
      ],
    ),
    Sample(
      'Spotify Clone',
      'This is an enormous spotify application ui that has been written with dart. Supports 4 albums, 4 playlists, An snippet of track screen with a dynamic video and animation to the lyrics section, with all the sign up section pages and choosing artists and podcasts and Even an scanner to scan spotify barcodes. The local data has been implemented in a way that works with bloc state management to keep the project clean and maintainable.',
      Assets.images.spotifyClone.path,
      'January 2024',
      'February 2024',
      [
        'Handles a complex series of animations',
        'Handles a video player as background',
        'A pixel perfect design based on the given UI'
      ],
    ),
    Sample(
      'Minimal Messenger',
      'This is a simple and minimal messneger app that user can make multiple emails to interact and chat with those emails. Theme switch has also been handled with bloc state management and is persistant. Firestore is used fore the chat database to show all the chat history, Firebase authentication is also used to make the users enabled to sign up or sign in to their account.',
      Assets.images.minimalMessenger.path,
      'April 2024',
      'April 2024',
      [
        'Project is setup is Firebase as backend',
        'Handles Authentication + Online chat service',
        'Has dark and light theme',
      ],
    ),
    Sample(
      'Apple Shop',
      """This is an enormous online shop project designed for apple products. It fetches data from API and lists all different types of categories, Products and more. Each product has a detail screen to show the product's all specifications, Comments, Gallery, Description, Price and even all the variants. Each of these products could be added to shopping cart and Hive database is responsible for storing all the user's prefrences.""",
      Assets.images.appleShop.path,
      'December 2023',
      'January 2024',
      [
        'Handles payment service',
        'Handles multiple aspects of an online shop',
      ],
    ),
    Sample(
      'Instagram Clone',
      'This is a prototype of instagram application with a complex ui desgin that could show user some posts. User has access to activity feed or even profile and could also use share button to share any post and more... The app has been written with pure dart language.',
      Assets.images.instagramClone.path,
      'October 2023',
      'November 2023',
      [
        'Pixel perfect UI Design',
        'Handles complex and challenging UI',
      ],
    ),
  ];
}
