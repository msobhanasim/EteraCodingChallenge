# Etera Map Search Results – Coding Challenge

## Task Description

This project was implemented as part of a coding challenge for **Etera**.  
The objective was to build a **map-based search results screen** similar in behavior to Google Maps, with a strong focus on **UI composition**, **interaction patterns**, and **architectural clarity**, rather than backend integration.

The screen represents a globally accessible results page that can be navigated to from multiple parts of the app. It combines a map view, a static search header with filters, and a bottom-up results sheet that drives most user interactions.

The key challenge of this task lies in handling the **bottom sheet interaction model**, including its transitions between partially visible, expanded, and collapsed states, while maintaining a clear and intuitive user experience.

---

## Assumptions Made

To complete this task efficiently and within scope, the following assumptions were made based on design review and clarifications:

1. No API integration is required, all data is provided via mock services.
2. The screen can be navigated to from multiple entry points and lives as a common, reusable module.
3. The search bar on this screen is non-editable and acts as a display component only.
4. Filter chips are static UI elements and do not perform any real filtering logic.
5. The initial state of the results sheet is partially visible.
6. The bottom sheet transitions to expanded or collapsed states based on user scroll and drag gestures.
7. Apple Maps is acceptable as a placeholder map implementation.
8. Image loading and caching optimizations are out of scope for this challenge.
9. Faster completion is preferred, with no strict deadline imposed.

All assumptions are documented to ensure transparency and alignment.

---

## UI / UX Considerations

While implementing the design, the following UI and UX aspects were considered:

- The bottom sheet is treated as the primary interaction surface, clearly separated from the map context.
- The sheet behaves as a state-driven component to avoid ambiguous transitions.
- Filters remain visible at all times to allow quick refinement without additional navigation.
- The initial partially expanded state provides immediate context without overwhelming the user.
- Visual hierarchy is maintained so that map exploration and result browsing feel connected but not visually merged.
- Interaction behavior closely mirrors familiar patterns found in Google Maps to reduce cognitive load.

Where appropriate, design trade-offs and clarifications are documented directly in code comments.

### UX Observations and Potential Improvements

During implementation, a few UX-related observations emerged that could be explored further from a design perspective:

- The bottom-up sheet transitions through three states: **collapsed**, **partially visible**, and **fully expanded**. While this interaction is functional, it can feel slightly ambiguous. Conceptually, a bottom sheet is often perceived as a top-level, dismissible surface that can fully hide and reappear. In the current design, however, the sheet progressively integrates into the main screen as it expands, rather than remaining a clearly separable overlay. This may introduce some uncertainty for users during interaction.

- A stronger visual or behavioral distinction between the sheet and the underlying content, especially in the fully expanded state, could help reinforce the sheet’s role as the primary interaction surface.

- The filter controls currently live outside the bottom sheet, on the parent screen. From a UX standpoint, it may feel more intuitive for filters to be contained within the bottom sheet itself, since the sheet represents the primary results context. This could improve cohesion by keeping all result-related controls within a single interaction surface.

---

## Architectural Overview

The project follows a **MVVM (Model–View–ViewModel)** architecture:

- Views are implemented using SwiftUI and remain declarative and state-driven.
- ViewModels manage UI state and interaction logic.
- Services are abstracted behind protocols and injected into ViewModels via initializers.

This approach keeps dependencies explicit, improves testability, and allows easy future extension.

### App Structure and Modularity

The app is structured around a **modular architecture**:

- The app consists of multiple **Modules**
- Each module can contain one or more **Screens**
- All screen-specific code (views, view models, and supporting components) is encapsulated within its own dedicated folder

This structure improves code organization, feature isolation, and scalability as the app grows. Shared or cross-cutting functionality is placed outside feature modules to avoid duplication and promote reuse.

### Custom Bottom Sheet Implementation

The custom bottom sheet behavior was inspired by the following open-source project:

https://github.com/lucaszischka/BottomSheet

This repository provided a solid reference for handling multi-detent bottom sheets and coordinating scroll and drag gestures. The implementation used in this project adapts and simplifies these concepts to fit the specific scope and requirements of the challenge.

All bottom sheet–related code can be found under: `Shared/BottomSheet`

---

## Conclusion

This implementation prioritizes clarity, maintainability, and interaction correctness.  
The codebase is structured to allow easy extension into a production-ready feature, while staying focused on the core challenges defined in the task.

Thank you for the opportunity to work on this challenge.
