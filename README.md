TripNest

TripNest is a native iOS application built with SwiftUI that allows users to explore countries, search them, and save favorites with real-time Firebase synchronization and offline-first persistence.

🚀 Features

Browse countries with pagination

Search countries (case-insensitive, debounced)

View country details

Add / remove favorites

Firebase Realtime Database sync

Offline-first support with CoreData

Image loading with Kingfisher

MVVM + Repository architecture

Dependency Injection

Unit tests (10+)

Error handling with fallback strategy

🏗 Architecture

The project follows MVVM + Repository pattern:

UI Layer — SwiftUI Views

ViewModels — Business logic & state handling

Repository Layer — Data abstraction

Data Sources

REST API (RestCountries)

Firebase Realtime Database

CoreData (offline cache)

UI does not directly access API or Firebase.

🌐 Networking

External REST API:

RestCountries API (JSON)

Features:

Pagination

Debounced search

Error handling

Retry strategy

Fallback to local cache

💾 Offline-First Strategy

TripNest supports offline usage:

Countries are cached in CoreData

If network fails → app loads from cache

Favorites are stored in Firebase per user

Local cache ensures smooth UX without internet

🔐 Authentication

Firebase Authentication

Anonymous sign-in

User-scoped favorites

Session persistence

🔄 Realtime Feature

Firebase Realtime Database

Favorites are synced in real-time

UI updates automatically when data changes

🖼 Image Loading

Images are loaded using Kingfisher:

Asynchronous image downloading

Memory + disk caching

Performance optimized loading

🧪 Unit Tests

The project includes 10+ unit tests covering:

Pagination logic

Offset bounds

Search functionality

Case-insensitive search

Empty search behavior

Limit handling

Edge cases

Special characters search

Non-existing country search

Offset beyond range

All tests pass successfully.

📦 Tech Stack

Swift

SwiftUI

Firebase (Auth + Realtime DB)

CoreData

Kingfisher

XCTest

🛠 Setup Instructions

Clone repository

Open .xcodeproj

Add your own GoogleService-Info.plist

Run the project

📄 Release Quality

Clean architecture

Dependency Injection

No secrets in repository

Proper error handling

Tested and stable

Ready for release build

Native Mobile Development Project
iOS Final Assignment
