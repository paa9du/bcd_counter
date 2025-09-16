// Real Application Example: User Profile Feature
// 1. Entity (Domain Layer)
//
// Pure data object that represents the real-world thing.
//
// Example: A User entity has name, email, phoneNumber, dob, etc.
//
// Uses Equatable to compare objects (so Flutter UI knows when to rebuild).
//
// class User extends Equatable {
// final String name;
// final String email;
// final String phoneNumber;
// final DateTime dob;
//
// const User({
// required this.name,
// required this.email,
// required this.phoneNumber,
// required this.dob,
// });
//
// @override
// List<Object?> get props => [name, email, phoneNumber, dob];
// }
// 👉 Only defines what a User is.
// 👉 No JSON, no DB, no API stuff here.
//
// 2. Repository (Domain Layer, Abstract)
//
// Just the contract: what we can do with a user.
// abstract class UserRepository {
// Future<User> getUserProfile();
// }
// 👉 Says: “I can fetch a User Profile.”
// 👉 But doesn’t care how (API? DB? Hardcoded?).
//
// 3. Repository Implementation (Data Layer)
//
// Here’s where the real fetching happens.
//
// Usually talks to API, local database, or shared prefs.
//
// class UserRepositoryImpl implements UserRepository {
// final ApiClient api;
//
// UserRepositoryImpl(this.api);
//
// @override
// Future<User> getUserProfile() async {
// final json = await api.get("/user/profile");
// return User(
// name: json['name'],
// email: json['email'],
// phoneNumber: json['phone'],
// dob: DateTime.parse(json['dob']),
// );
// }
// }
// 👉 Actually converts raw data (JSON/DB rows) → Entity (User).
//
// 4. Use Case (Domain Layer)
//
// Business logic around the feature.
//
// class GetUserProfile {
// final UserRepository repository;
//
// GetUserProfile(this.repository);
//
// Future<User> call() async {
// // maybe add validation, caching, rules later
// return await repository.getUserProfile();
// }
// }
// 👉 Keeps rules simple, reusable, and testable.
//
//
// 5. UI / Bloc (Presentation Layer)
//
// Flutter widgets + Bloc/Cubit listen to use cases.
//
// class UserCubit extends Cubit<User?> {
// final GetUserProfile getUserProfile;
//
// UserCubit(this.getUserProfile) : super(null);
//
// void fetchUser() async {
// final user = await getUserProfile();
// emit(user);
// }
// }
// 👉 UI just calls UserCubit.fetchUser() and displays values.
//
//
// 🔹 Your Understanding (Summarized)
//
// ✅ Entity → define all fields (name, email, phone, dob) → compare with Equatable.
// ✅ Domain Repository → only the method signatures (like getUserProfile()), no implementation.
// ✅ Data Repository Impl → actual fetching (API, DB, cache, etc.).
// ✅ Use Cases → handle logic, prepare/validate/transform data for the UI.
// ✅ UI → shows it to the user.
//
// ⚡ Why this rocks in real apps?
//
// If tomorrow your app switches from REST API → GraphQL → Local SQLite, you only change the RepositoryImpl.
//
// UI and Domain stay the same.
//
// Business rules (use cases) don’t care about where data comes from.
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
