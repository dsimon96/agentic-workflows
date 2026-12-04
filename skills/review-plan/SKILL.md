---
name: review-plan
description: Skip optional review for a small change the same owner can verify directly. For a handoff, start with one fresh comprehension pass. Invoke Google EGM’s installed review skill for a focused comprehension check or a broader review of an engineering plan.
---

# Review the plan with EGM

Skip optional review for a small change the same owner can verify directly. For a handoff, start with one fresh comprehension pass. Invoke Google EGM’s `egm-review` with the actual design document as `TargetFile`. For “can someone execute this from the plan alone?”, select the comprehension test (`Step=6` in the installed version) and pass an empty `GoldfishContext`. This is one focused stage with one fresh reviewer. For broader design critique or implementation readiness, select the corresponding upstream stage or the full review and account for its reviewers and synthesis.

Let EGM own its isolation, stage-specific reading material, reports and human decision points. Hand its report path, accepted revisions and remaining decisions back to the workflow. If the host cannot provide the required fresh context, report the review as pending. Use a targeted follow-up when a revision changes the contract or leaves a material finding unresolved. Stop when the reader can recover the intended behavior and material findings have a disposition. A finding about feasibility calls for a probe or readiness review. Another comprehension pass answers a different question.
