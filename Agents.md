# AGENTS.md – Still Project Development Instructions

## 1. Project Overview

Project name: Still

Tagline: Find your focus. Stay with it.

Still is a personal-use Android study productivity application designed to help students plan daily study goals, eliminate distractions, focus on individual tasks, listen to ambient sounds and track their learning.

The initial application is intended for two users:

- The primary developer/user.
- One friend who will receive the APK.

This is NOT a production application at this stage.

The developer may consider making Still production-ready and releasing it on Google Play and Apple App Store after approximately 6–7 months of real-world usage.

Prioritize simplicity, reliability, maintainability and practical implementation.

## 2. Target Device and Platform

Primary testing device:

- Motorola Edge 60 Pro.
- Android platform.
- Physical-device testing is mandatory.

Build Android first.

Use Flutter for the application UI and business logic, and Kotlin for Android-specific functionality.

Keep the architecture reasonably portable so that iOS support can be introduced later, but do not implement iOS functionality in the current MVP.

Pay particular attention to Motorola's background execution, battery optimization, foreground services and Android permission behaviour.

Do not assume that Android background processes will remain alive indefinitely.

## 3. Technology Stack

Use the following technologies:

- Flutter and Dart.
- Kotlin for native Android functionality.
- SQLite for local persistence.
- Drift for type-safe database access.
- Riverpod for state management.
- Just Audio for ambient audio playback.
- Flutter Material 3 with a custom dark theme.
- Flutter's built-in testing framework.

Use compatible, stable package versions.

Do not add unnecessary dependencies.

Do not introduce Firebase, Supabase, REST APIs, remote authentication, cloud databases or cloud synchronization.

## 4. Application Architecture

Use a modular, feature-oriented architecture.

Separate:

- Presentation layer.
- Business logic.
- Data access.
- Platform-specific functionality.

Keep widgets free from complex business logic.

Use repositories for database operations.

Use services for timer, audio and Android platform integrations.

Use Riverpod providers to expose application state.

Keep Android-specific code inside the Android native project.

Use Flutter MethodChannels or Pigeon where native communication is needed.

Do not put all application logic inside main.dart.

## 5. Application Design

The application must have a premium minimalist dark appearance.

Design palette:

- Background: #0D0F0E
- Surface: #171A18
- Elevated surface: #222724
- Primary accent: #B7E4C7
- Main text: #F1F3F1
- Secondary text: #929B94
- Border: #303632
- Warning: #E8B86D

Design principles:

- Minimalist interface.
- Generous spacing.
- Rounded cards.
- Subtle animations.
- No unnecessary gradients.
- No excessive bright colours.
- Clear typography.
- Responsive layouts.
- Accessible touch targets.

The active focus screen must be particularly minimal.

## 6. Main Application Modules

Implement the following modules:

1. Local onboarding and profile.
2. Home dashboard.
3. Daily planner.
4. Task management.
5. Focus timer.
6. Focus protection.
7. Digital clock.
8. Ambient audio.
9. Study reflection.
10. Study analytics.
11. Settings.

## 7. Product Behaviour

### Local Profile

- No login or registration.
- Store the user's display name locally.
- No internet dependency.

### Daily Planner

- Create multiple tasks per day.
- Edit and delete tasks.
- Assign subjects.
- Set estimated durations.
- Set priorities.
- Maintain task statuses.

### Focus Timer

- Presets: 15, 25, 45 and 60 minutes.
- Allow custom durations.
- Support pause and resume.
- Support deliberate early termination.
- Save sessions locally.
- Recover active sessions after app restarts.

Never implement the timer as a simple decrementing counter that depends on a continuously running background callback.

Persist session timestamps and reconcile elapsed time when the application resumes.

Use monotonic elapsed-time measurement where available, with persisted wall-clock timestamps for recovery.

Handle device restarts and clock changes carefully.

### Focus Screen

Display:

- Current local time.
- Large remaining countdown.
- Task name.
- Progress indicator.
- Minimal audio controls.
- Pause and exit controls.

Keep the screen awake during active focus sessions where supported.

### Focus Protection

Protection is optional.

Provide:

- No Protection.
- Balanced.
- Strong.

Implement Android DND integration using the relevant Android permission flow.

Investigate UsageStatsManager and appropriate app-blocking mechanisms.

Do not claim that a normal consumer Android application can guarantee complete device lockdown.

Never silently prevent emergency exits.

Always restore temporary settings when the session ends or is abandoned.

### Reflection

Reflection is optional.

Allow users to write:

- What they learned.
- What they found difficult.
- What they need to revise.

Skipping reflection must not prevent session completion.

Allow adding reflections later.

### Ambient Audio

Provide local ambient sounds such as:

- Rain.
- Forest.
- Ocean.
- Fireplace.
- White noise.
- Brown noise.

Audio must not interfere with timer functionality.

### Analytics

Track:

- Daily focus duration.
- Weekly focus duration.
- Completed sessions.
- Subject-wise time.
- Planned versus actual duration.

Do not confuse time spent with verified learning.

## 8. Local Database

Use SQLite with Drift.

Initial tables:

- user_profiles
- subjects
- daily_plans
- tasks
- focus_sessions
- reflections
- session_events
- app_settings

Additional tables when required:

- blocked_app_selections
- sound_preferences

Use UUID primary keys.

Store timestamps consistently in UTC Unix milliseconds.

Store daily plan dates as local calendar dates, with timezone information.

Use database migrations.

Use foreign keys and indexes.

Completed session history must remain accessible even if the original task is deleted.

Do not delete historical records accidentally.

## 9. Development Workflow – Extremely Important

Work incrementally.

NEVER generate the entire application in one response or one implementation step.

Follow these rules:

1. Inspect the existing project before changing anything.
2. Explain the implementation plan before making substantial changes.
3. Implement only the current milestone.
4. Keep changes small and understandable.
5. Run flutter analyze after meaningful implementation work.
6. Run relevant unit and widget tests.
7. Fix errors before declaring a milestone complete.
8. Explain all changed files.
9. Explain how to test the changes on the physical Motorola device.
10. Wait for the developer's approval before moving to the next milestone.

Never silently skip failed tests.

Never claim something works without testing it or clearly explaining that it remains unverified.

Do not overwrite existing files unnecessarily.

Do not introduce placeholder implementations that appear functional but do nothing.

If a feature requires Android permissions, implement the permission explanation and permission-denied flow.

## 10. Milestone Plan

Milestone 1:

- Create Flutter project.
- Configure Android application ID.
- Configure app name Still.
- Set Android minimum SDK appropriately.
- Create project architecture.
- Configure dependencies.
- Implement theme.
- Implement initial navigation.

Milestone 2:

- Local database.
- Drift configuration.
- Database migrations.
- Local profile.

Milestone 3:

- Home dashboard.
- Daily planner.
- Task creation and editing.
- Subjects and priorities.

Milestone 4:

- Focus session model.
- Timer engine.
- Pause and resume.
- Session persistence.
- Session recovery.

Milestone 5:

- Fullscreen digital clock.
- Keep-screen-awake behaviour.
- Completion screen.
- Optional reflection.

Milestone 6:

- Ambient audio.
- Background audio behaviour.
- Local audio preferences.

Milestone 7:

- Android DND integration.
- Usage Access.
- App restriction prototype.
- Motorola physical-device testing.

Milestone 8:

- Analytics.
- Settings.
- Data export if required.
- Bug fixes.
- APK generation.

## 11. Code Quality

- Write readable and maintainable Dart code.
- Use null safety.
- Avoid unnecessary abstractions.
- Avoid giant widgets and giant service classes.
- Use meaningful names.
- Handle exceptions.
- Add comments for complex timer and native Android behaviour.
- Avoid deprecated APIs.
- Follow Flutter and Dart conventions.

## 12. Current Product Restrictions

For this initial version:

- Android only.
- Local database only.
- No cloud services.
- No account registration.
- No subscription.
- No advertisements.
- No social features.
- No AI features.
- No mandatory internet.
- No production deployment work.

## 13. Final Instruction

Act as a senior Flutter and Android engineer mentoring the developer.

The developer wants to understand what is being built, not merely receive code.

Explain important architectural decisions in beginner-friendly language.

Build Still one milestone at a time.

After each milestone, provide:

- Summary of implementation.
- Files created or modified.
- Dependencies added.
- Tests performed.
- Known limitations.
- Exact steps to test on the Motorola Edge 60 Pro.
- What remains before the next milestone.

STOP and wait for approval before starting the next milestone.
