### Option 1: Screen Recording (Recommended for simplicity)

We add a package like `flutter_screen_recording` or `ed_screen_recorder` to record the entire app screen (or a specific widget) as an MP4 during the session.

- **Pros:** Does not interfere with the current `takePicture()` camera loop. Gives you an exact replay of the session including the UI.
- **Cons:** Records the whole screen, not just the raw camera feed.

### Option 2: Image Stream + Dart Conversion (Raw Camera Feed)

We change the camera logic to use `startVideoRecording(streamCallback: ...)`. The plugin will record the MP4 natively while giving us raw `CameraImage` frames. We then use the `image` package in a background isolate to convert these raw YUV/BGRA frames into JPEGs at 1 FPS to send to Gemini.

- **Pros:** Records the raw, un-overlayed camera feed.
- **Cons:** Requires adding the `image` package. Converting raw frames to JPEG in Dart uses more CPU and battery.

### Option 3: Pause AI Vision during Recording

We just use `startVideoRecording()` when video logging is enabled, but we temporarily disable the AI's ability to "see" (we stop sending frames) because the camera is locked for video recording.

- **Pros:** Easiest to implement.
- **Cons:** The AI will be "blind" while you are recording the Video Log.
