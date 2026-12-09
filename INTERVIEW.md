1. What is Flutter?

Flutter is a framework for building cross-platform applications using Dart. I use it to build the ReadTrack mobile application. Flutter uses its widget system to construct the user interface.

2. What is a widget?

A widget is an immutable description of part of the user interface. In ReadTrack, screens, buttons, text, and lists are built using widgets. Widgets are configurations; the framework manages their corresponding elements and rendering.

3. What is the difference between StatelessWidget and StatefulWidget?

StatelessWidget describes UI that does not manage mutable state internally. StatefulWidget is used when a widget needs mutable state during its lifetime. Its State object manages that state and can call setState() to request a rebuild.

4. What is setState()?

setState() tells Flutter that the state of a widget has changed. It is used for local UI changes such as updating a selected tab or form state. It schedules a rebuild rather than directly drawing pixels.

5. What is BuildContext?

BuildContext represents a widget's location in the widget tree. It is used to access inherited information such as Provider. It should not be stored in a model or used after its widget has been disposed.

6. What is prop drilling?

Prop drilling means passing data through multiple widgets just to reach a deeply nested widget. It can make an application harder to maintain. Provider can help share app-wide state without manually passing it through every intermediate widget.

7. What is ChangeNotifier?

ChangeNotifier is a Flutter foundation class that notifies listeners when its state changes. In ReadTrack, it is used for managing application state. Calling notifyListeners() informs listening widgets that they may need to rebuild.

8. What is Provider?

Provider is a package that makes objects available to widgets in the widget tree. In ReadTrack, it provides state-management objects to screens. ChangeNotifierProvider can create and dispose of a ChangeNotifier instance.

9. What is the Repository pattern?

The Repository pattern separates data access from the presentation layer. ReadTrack uses repositories to communicate with Open Library and MockAPI. It also allows real and fake implementations to be exchanged without rewriting the screen.

10. What is the difference between watch, read, and select?

watch listens for changes and rebuilds the widget when the provided value changes. read accesses the object without subscribing to changes, making it appropriate inside button callbacks. select listens to a specific property, reducing unnecessary rebuilds.

11. What is asynchronous programming?

Asynchronous programming allows an operation to complete without blocking the normal execution flow. In ReadTrack, it is used when making REST API requests. Dart uses Future, async, and await to manage asynchronous operations.

12. What is an HTTP request?

An HTTP request is a message sent by a client to a server to perform an operation. ReadTrack uses HTTP requests to retrieve books and manage reading records. Common methods include GET, POST, PUT, and DELETE.

13. What is an API exception?

An API exception represents a failure during communication with or processing of an API request. The repository layer maps network and server failures into meaningful exceptions. This allows the presentation layer to display an appropriate error state instead of handling raw HTTP responses.

14. What is the difference between JSON int and double in Dart?

JSON integer values decode into Dart int, while decimal values decode into double. In a model's fromJson() method, use (json['value'] as num).toDouble() when both formats are possible. as double is a cast, not a conversion, so it can throw when the server sends an integer.

15. What are fromJson() and toJson()?

fromJson() converts a JSON map into a Dart model object. toJson() converts the Dart object back into a JSON-compatible map. These methods allow ReadTrack to exchange structured data with its APIs.

16. What is null safety?

Null safety helps prevent unexpected null values from being used as non-null values. Dart uses ? to indicate that a variable can contain null. Model fields must reflect whether the API actually guarantees a value.

17. What are the four UI states of an API-driven screen?

They are loading, error, empty, and data. A screen should display the appropriate state depending on the repository result. Separating these states makes the interface more predictable when the network fails or returns no records.

18. What is a fake repository?

A fake repository is an alternative implementation that provides controlled data without calling a real server. ReadTrack uses fake repositories for demonstrations and testing. This makes it possible to test application behaviour without depending on network availability.

19. What is dependency injection?

Dependency injection means supplying an object with the dependencies it needs instead of constructing them internally. A repository can be passed into a ChangeNotifier through its constructor. This makes the model easier to test because a fake repository can replace the real implementation.

20. What is the purpose of unit and widget tests?

Unit tests verify individual pieces of logic, while widget tests verify UI behaviour. In ReadTrack, they can test model conversion, repository behaviour, and screen states. flutter test executes the project's Dart and Flutter tests.
