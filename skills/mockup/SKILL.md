---
name: mockup
description: Design a UI change with the user before any production code. Use for a new screen, a redesign, or a complaint that a UI is unclear, cluttered, dated or inconsistent.
---

# Mockup

Do not write production code until the user chooses a design.

1. **Understand.** Look at the current screen in the running app and take a screenshot. Say the problem in one sentence.
2. **Collect the rules.** Find the components, colors, spacing and text style that the product already uses.
3. **Make 2-3 options.** Each one is a complete screen with realistic content, not a sketch. Make the options different in layout or flow, not only in color.
4. **Show them side by side.** Label them A, B and C. Give one strength and one weakness of each. Recommend one.
5. **Revise.** The user can combine parts, for example "A with the header from C". Show the new version. Repeat until the user approves it.
6. **Record it.** Put the approved mockup in the issue with `track-work`.
7. **Build it.** Then put the result next to the mockup at the same screen size. Fix or list each difference.
8. **Let the user try it.** Start a local version and give the link.

Check each option for these points:

- The main action is clear.
- The screen is not cluttered, and space is not wasted.
- It works on a small screen, with a keyboard, and in dark mode if the product has one.
- It covers the empty, loading and error states, and long text.

Keep mockup files out of the production code. Do not commit them unless the user asks.
A small fix that restores the approved design, such as a wrong color or a broken layout, does not need a mockup.
