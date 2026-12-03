# Lab 2: Profile Card

## Goal

Build a single-screen profile card that demonstrates widget composition and a
small piece of local state.

## Tasks

1. Start from `hello_flutter` or create a Flutter project with
   `flutter create widgets_lab`.
2. Create a `ProfileCard` widget with:
   - An avatar using `CircleAvatar` with an `Icon` or `FlutterLogo` (or a
     `NetworkImage`).
   - A name and a smaller subtitle or title.
   - A `Row` of profile statistics, such as posts, followers, and following.
   - A follow button that toggles between **Follow** and **Following**, using a
     `StatefulWidget` and `setState`.
3. Use a `Scaffold` with an `AppBar`, and center a padded `Column` in the body.
4. Prevent overflow on small screens by wrapping text and using `Expanded`
   where appropriate.
5. Extract a reusable, stateless `ProfileStat` widget for each statistic.

## Acceptance criteria

- Uses `MaterialApp`, `Scaffold`, and `AppBar`, with the content centered.
- Demonstrates `Row`, `Column`, and `Container` with appropriate spacing and
  alignment.
- Includes a stateful button that updates the UI when tapped.
- Shows no overflow warnings in a debug build.

## Preview

![Profile card preview](image1.png)
