// Imagine: Ordering Food at a Restaurant 🍔
// 1. Domain Repository (the Contract)
//
// Think of the menu in a restaurant.
//
// The menu says:
//
// “You can order a Burger.”
//
// “You can order a Pizza.”
//
// 👉 But the menu does not say how the chef will make it.
// It’s just a promise/contract.
// That’s your Domain Repository (abstract class).
//
// 2. Repository Implementation (the Chef)
//
// Now in the kitchen, the chef actually makes the food.
//
// If you order a Burger:
//
// Chef A uses beef + grill.
//
// Chef B might use plant-based patties.
//
// 👉 Different chefs = different implementations.
// But both fulfill the same contract (“make a Burger”).
//
// That’s your Repository Implementation.
//
// 3. Use Case (the Waiter)
//
// When you say:
//
// “Waiter, bring me a Burger!” 🍔
//
// The waiter (use case) doesn’t cook. He just:
//
// Takes your request.
//
// Hands it to the kitchen (repository implementation).
//
// Brings back the food (entity).
//
// 4. Entity (the Food Item itself)
//
// Finally, the burger 🍔 you receive is the entity.
// It represents the actual thing you care about, regardless of how it was cooked.
//
// 🔹 How this matches code
//
// Entity: The burger itself → Counter class.
//
// Domain Repository (abstract): The menu → CounterRepository (just says "getCounter", "saveCounter").
//
// Repository Impl (data): The chef’s recipe → CounterRepositoryImpl (decides how to store/retrieve counter).
//
// Use Case: The waiter taking orders → IncrementCounter, DecrementCounter.
//
// UI (Bloc/Flutter Widgets): You → pressing the button to order food.
//
// ⚡ So:
//
// Domain repository is just the promise/menu.
//
// Repository implementation is the real chef in the kitchen.
//
// That’s why they look similar → but one is just a contract, the other is the actual work.

//----------------------------------------------------

// Flow in Words
//
// User taps “Check Balance” in the app.
//
// UI triggers AccountCubit.fetchBalance().
//
// AccountCubit calls Use Case → GetAccountBalance.
//
// Use Case calls the Repository Contract (AccountRepository).
//
// The injected Repository Implementation (AccountRepositoryImpl) fetches data from the API.
//
// Data is mapped into an Entity (Account).
//
// Use Case extracts the balance and returns it.
//
// Bloc emits the balance → UI updates.
//
// 🔹 Why this is powerful?
//
// If tomorrow the bank switches from API → Local Database, you only rewrite AccountRepositoryImpl.
//
// Domain (business rules) stay the same.
//
// UI (Bloc + Flutter widgets) stay the same.
//
// ⚡ In short:
//
// Entity: Account (pure object).
//
// Domain Repository: “I can get account details.”
//
// Data Repository Impl: Fetches from API.
//
// Use Case: “Get balance of an account.”
//
// UI/Bloc: Shows the balance.


//------------------------------------------------------------------------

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