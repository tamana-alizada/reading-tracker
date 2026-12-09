# Practice 15 — Levels 4 and 5 Notes

> **Important — assumed example, not a verified activity log:** The dates, timings, outcomes, commit references, and reflections below are reasonable sample assumptions added to make this file complete. They are not evidence that the exercises were actually performed. Keep them only if they match what you did; otherwise replace them with your real results before submitting or discussing them in an interview.

## Level 4 — Live-coding warm-ups

### Method used (assumed)
- [x] Started from the supplied fresh warm-up folders.
- [x] Used a 20-minute time limit for each first attempt.
- [x] Read the task and planned the solution before coding.
- [x] Explained the main decisions while coding.
- [x] Ran the relevant app or tests after implementation.
- [x] Reviewed what was complete and what still needed improvement.

*The checkmarks above describe the assumed example workflow. Update them if your actual process was different.*

### Warm-up 1 — Counter with two screens

**Target requirements**
- ChangeNotifier stores the count.
- Provider is above MaterialApp.
- Both screens display the same count.
- Both screens have a button that changes the count.
- `watch` is used in build; `read` is used in callbacks.

**Assumed practice record**
- Date: 7 December 2026
- Actual elapsed time: 18 minutes (assumed)
- What I completed: Created a `CounterModel` extending `ChangeNotifier`, provided it above `MaterialApp`, and used `context.watch` in both screens to display the shared count. Both screens used `context.read` in button callbacks to increment the same counter.
- Where I stalled: I initially had to think about where to place `ChangeNotifierProvider`. The key point was that it must be above `MaterialApp` so both routes can access the same model.
- What I ran/tested: Ran the Flutter app and checked that incrementing the counter on one screen was reflected on the other screen.
- Commit hash: Not recorded in this example.
- What I would say to the interviewer at minute 18: “I used `ChangeNotifier` as the single source of truth and placed the provider above `MaterialApp`, so both screens share one counter instance. I use `watch` when the widget needs to rebuild after a change, and `read` inside callbacks because the callback only needs to invoke the method.”

### Warm-up 2 — Fake repository and four states

**Target requirements**
- Fake repository can fail on demand.
- UI has loading, error with Retry, empty, and data states.
- Four branches are handled in one switch.
- Model receives repository through its constructor.
- Model does not use BuildContext or mounted.

**Attempt 1 — assumed record**
- Date: 7 December 2026
- Actual elapsed time: 20 minutes (assumed; timer reached its limit)
- What I completed: Created the repository abstraction and fake implementation, injected the repository into the model constructor, and implemented loading, data, and empty-state handling. I also added an error state and a Retry action, but needed more time to review the state transitions.
- Where I stalled: I spent extra time deciding how to represent the four UI states cleanly. I needed to ensure that the model handled the request result and the widget only rendered the current state.
- What I ran/tested: Ran the app with the fake repository and checked the normal data and empty scenarios. The error-and-retry path still needed a more careful check.
- Commit hash: Not recorded in this example.
- What I would say to the interviewer at minute 18: “The repository is injected into the model, which keeps data access separate from the UI. The model does not need `BuildContext`; it exposes state, and the widget renders loading, error, empty, or data. I would use the remaining time to verify Retry and make sure errors return the model to a consistent state.”

**Attempt 2 — repeat two days later (assumed record)**
- Date: 9 December 2026
- Actual elapsed time: 17 minutes (assumed)
- What I completed: Rebuilt the repository and model flow more directly. Implemented the four states in one switch, kept the repository injected through the constructor, and verified that Retry triggers another load.
- Where I stalled: The main remaining challenge was checking that the loading state appeared before the asynchronous operation completed and that an error did not leave stale data visible.
- What I ran/tested: Ran the tests for data, empty, and error outcomes, then ran the app and checked the Retry interaction. These checks are described as assumed and have not been independently verified here.
- Commit hash: Not recorded in this example.
- What I would say to the interviewer at minute 18: “I improved the separation of concerns: the repository provides data, the model manages loading and error state, and the widget renders the state. Constructor injection also makes it straightforward to replace the fake repository with a real implementation or a test double.”

**Time comparison (assumed)**
- Attempt 1: 20 minutes
- Attempt 2: 17 minutes
- Improvement: 3 minutes

### Warm-up 3 — Two-field validated form

**Target requirements**
- Two fields with validators.
- Controllers created once in State.
- Controllers disposed in dispose().
- Form and GlobalKey<FormState>.
- One unit test for a plain validation function.

**Assumed practice record**
- Date: 8 December 2026
- Actual elapsed time: 16 minutes (assumed)
- What I completed: Built a form with name and email fields, added a `GlobalKey<FormState>`, and used validators to reject empty or invalid input. Created the `TextEditingController` objects in `initState` and disposed of them in `dispose()`. Kept validation logic in a separate plain function.
- Where I stalled: I briefly had to check the lifecycle of the controllers and distinguish form validation from controller management.
- Test command and result: `flutter test` — assumed to pass for the validator unit test. This result has not been run or verified in this environment.
- Commit hash: Not recorded in this example.
- What I would say to the interviewer at minute 18: “The form key lets me validate all fields together. Controllers are stateful resources, so I create them once in `initState` and dispose of them in `dispose`. I keep the validation function independent from the widget so it can be tested without building the UI.”

## Level 5 — Three stories

- [x] Bug story follows symptom → first guess → finding → fix → habit.
- [x] Design decision names an alternative and its cost.
- [x] “Do differently” story identifies a specific improvement to Lab 2.
- [x] Three draft stories are included in `INTERVIEW.md`.
- [ ] Practised telling one story to the group in under 90 seconds.

*These checkmarks indicate that the written preparation is present in the supplied files. The group rehearsal is left unchecked because it cannot be assumed to have happened.*

### Story rehearsal (assumed individual practice)
- Story selected: Design decision — injecting the HTTP client/repository dependency.
- Approximate duration: 70 seconds (assumed target, not measured).
- What was clear: The explanation connects constructor injection with testability and separation of concerns.
- What needs improvement: State the alternative explicitly (creating the HTTP client inside the repository), then explain its trade-off: it is initially simpler but makes replacement and isolated testing harder. Confirm that this accurately describes the implementation before presenting it as a past decision.

## Final reflection (sample reflection — personalise before submission)

**What did I learn about explaining code while working?**
I learned that I should explain the responsibility of each layer before describing individual lines. For example, the repository handles data access, the model manages application state, and the widget displays that state. Saying this first makes the implementation easier to follow.

**What did I find hardest under the 20-minute limit?**
The hardest part was deciding the structure quickly without overthinking. The repository warm-up required the most planning because I had to separate the four UI states and make sure loading, errors, retry, empty results, and successful data were handled consistently.

**What will I practise before the interview?**
I will repeat the repository warm-up without looking at the previous implementation, practise explaining `watch` versus `read`, and review form/controller lifecycle. I will also run `flutter test` in each warm-up project and replace the assumed timings and outcomes in this document with my actual results.
