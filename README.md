# My Flutter Learning Journey

Welcome! This repository documents my personal journey of learning Flutter.

**Background:** I'm coming from a React Native background, so I'll be comparing concepts and noting differences as I go.

I'm using this project to experiment with code, build small features, and track my progress as I dive into this new cross-platform framework.

## About This Project

This starts as a standard Flutter application, but will evolve as I learn new concepts and add more complexity.

## Getting Started

If you're also learning, or coming from React Native like me, here are some resources that are helping:

- [Flutter for React Native Developers](https://docs.flutter.dev/get-started/flutter-for/react-native-devs) - Essential mapping of concepts!
- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

## Current Progress

I'm currently working on building reusable UI components.

### 1. Responsive Grid Widget
I've built a custom `ResponsiveScrollableGrid` widget that handles responsive layouts without external packages.
- **Location:** `lib/widgets/grid.dart`
- **Features:**
  - Auto-calculates columns based on parent width (similar to container queries)
  - Customizable breakpoints via a `columnTemplate` map
  - Handles spacing and padding dynamically using `LayoutBuilder` and `Wrap`

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
