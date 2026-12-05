## Run the application

This is a Flutter project. From the workspace root, run:

```powershell
cd .\cruz_mobprog
flutter pub get
flutter run -d chrome
```

Alternatively, open the workspace in VS Code and use **Run > Start Debugging** with the
**Cruz MobProg (Chrome)** configuration.

## Discussion

### Integrating widgets into other screens

I integrated reusable widgets by importing them into the screen that needs them and passing screen-specific values through their constructors. For example, `HomeScreen` combines `NewsFeedScreen`, `NotificationScreen`, and `ProfileScreen` in a `PageView`, with the bottom navigation bar switching between them. `NewsFeedScreen` builds a `NewsFeedCard` for each post and passes the author, message, date, likes, and image assets. `ProfileScreen` reuses `PostCard`, `CustomInformation`, `CustomButton`, and `CustomText` to build its Posts and About sections. This keeps each widget focused on displaying its data while screens decide which data to show.

### Challenges and how I addressed them

One challenge was supporting both network images and bundled image files. They need different Flutter widgets: network URLs use `Image.network` or `NetworkImage`, while project files use `Image.asset` or `AssetImage`. I added the local image files to the asset list in `pubspec.yaml` and made the profile gallery load `sunset.jpg` as an asset. This avoids treating a local path as a web URL, which caused 404 errors. I also gave the first profile post Shiela’s avatar so it would not fall back to the generic person icon.

Another challenge was combining tabs and scrolling content without unbounded-height layout errors. The profile uses a `TabBarView` inside a `SizedBox` with a fixed height so it can live within the surrounding scroll view. Reusable widgets also use `ScreenUtil` for dimensions and text sizes, keeping spacing and typography consistent across screens.