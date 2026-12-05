# Route the work from evidence

Look at scope clarity, available verification, the cost of a wrong decision, and which parts depend on one another. Choose a route for the work you can see now.

| What the evidence shows | Recommend | Reassess when |
| --- | --- | --- |
| Behavior is settled and a public check reproduces the failure. | Build through that seam, then self-review if running the whole workflow. | The change affects a different behavior or the check stops distinguishing the failure. |
| The failure is unclear or hard to reproduce. | Investigate with one feedback loop. Use separate investigators when they can test different explanations against the same evidence. | A reproduction isolates the cause, or an unresolved preference turns it into a design question. |
| The goal is clear and a design choice remains. | Call the Skill tool with "grilling" (Matt Pocock's) to settle it interactively. Run a cheap probe for a reversible choice. Use pstack's `arena` if independent alternatives could change a material decision. | Evidence settles the choice, or a prerequisite shared by the candidates fails. |
| A selected design is costly to reverse, needs handoff, or has a specific unresolved risk. | Choose the EGM mode for comprehension, design critique, or implementation readiness. | A revision changes the review basis or a new finding changes the design. |
| Several implementation slices have stable interfaces and independent checks. | Use isolated owners and one integrator. | A shared contract starts changing, or the isolated checks miss an integrated behavior. |

For example, a retry patch can start at build if a test establishes the agreed outcome. If the test exposes a new decision about how to handle a partial commit, return to design and bring that decision to the user. Run a comparison only when different designs could change the choice.

Honor the user's endpoint, explicit stage requests, coordination limits, and required independent work. Full-auto can change the route within delegated scope. It still surfaces material choices the brief leaves open. Keep route explanations in chat and reuse existing artifacts for a resume.
