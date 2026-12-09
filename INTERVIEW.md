# Practice 15 — Level 5: Three Interview Stories

**Important:** The assignment requires stories from your own semester. These are structured drafts based on the technical examples and design topics in the practice materials. Keep a story only if it matches something you genuinely experienced or decided. Replace any inaccurate details with your actual experience before presenting it.

## 1. Bug story — JSON integer versus double

**Five beats**

1. **Symptom:** A value from an API response could fail during model parsing when the server returned a whole number.
2. **Wrong first guess:** I first suspected that the API response itself was malformed.
3. **What found it:** Looking at the decoded JSON and the model's `fromJson` conversion showed that JSON can represent a numeric value as either an integer or a decimal.
4. **Fix:** Instead of casting directly to `double`, I used `(json['value'] as num).toDouble()` for a field that accepts either numeric representation.
5. **Habit:** I now check the actual JSON types and test model parsing with both whole-number and decimal values.

**One-minute spoken draft**

"One bug pattern I learned to watch for in REST clients is a JSON number arriving as an integer when the Dart model expects a double. My first assumption was that the API response was wrong. I checked the decoded response and the model conversion, and found that JSON integers decode to Dart `int`, while decimal values decode to `double`. I changed the conversion to go through `num` and then call `toDouble()`. The habit I took from this is to inspect real API payloads and test model parsing with both integer and decimal examples."

**Truth check before using:** Use this as your personal bug story only if you actually encountered this failure in your semester. Otherwise replace it with a real defect and preserve the five-beat structure.

## 2. Design decision — repository receives an HTTP client

**Alternative:** Calling `http.get` directly from a screen or constructing the HTTP client inside every repository method.

**Decision and trade-off:** Inject the HTTP client through the repository constructor. This makes the dependency explicit and allows tests to provide a fake client; the small cost is that the app must wire the dependency at the composition root.

**One-minute spoken draft**

"In the REST client, I would keep HTTP communication inside the repository rather than calling the API directly from a screen. The alternative is simpler at first: put `http.get` in the widget and handle the response there. But that couples the UI to transport details and makes it harder to test without a real server. Passing an `http.Client` into the repository constructor makes the dependency replaceable, so production can use a real client and tests can use a controlled fake. The trade-off is a little more setup at the app's composition root, but the repository becomes easier to test and reuse."

**Make it personal:** Confirm that your actual repository accepts an injected client before saying "I implemented this." If it does not, present this as a design you would choose, not as completed work.

## 3. One thing I would do differently in Lab 2

**Specific improvement:** Build and test the fake repository before building screens against the real API.

**One-minute spoken draft**

"If I started Lab 2 again, I would implement the repository interface and fake repository before building the screens. The alternative we can easily fall into is building the UI around the first real API response and only adding fake data later. That can make the UI depend on details of the live service and delays testing error, empty, and loading states. With a fake repository first, I could control those states from the beginning and build the screen against a stable contract. I would still integrate the real API afterward, but the UI and its tests would not depend on network availability."

**Make it personal:** Change "we" or "I" to accurately reflect your team's actual workflow. Add one concrete moment from your Lab 2 work if possible.

## 90-second group presentation checklist

- [ ] Choose one story that genuinely happened.
- [ ] Explain the context in one sentence.
- [ ] Name the alternative or wrong first guess.
- [ ] Explain the technical finding or trade-off.
- [ ] End with the habit or lesson.
- [ ] Time the story; keep it under 90 seconds.
