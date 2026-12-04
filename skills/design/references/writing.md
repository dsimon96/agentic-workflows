# Write and revise a design document

Invoke pstack's installed `technical-writing` before drafting. Use its explanation mode for design rationale and record the decision, constraints, alternatives, evidence, and failure cases. Put the implementation steps and acceptance checks in the project's expected format. Keep an Implementation Plan heading when the selected EGM mode needs that boundary.

Invoke pstack's `unslop` on prose you add or revise. Keep the user's terminology, accepted behavior, cited evidence, review requirements, and exact names of interfaces or commands. If `technical-writing` has already run its `unslop` pass on the current prose, reuse that result. If an upstream skill will publish the document, apply both passes before publication. Use the next pass to check any prose a review changed.

If a writing skill is unavailable, state which pass was unavailable. Keep the document concise and specific, then continue within scope. A style pass leaves required review tied to the original revision until the diff establishes that the reviewed substance still applies.
