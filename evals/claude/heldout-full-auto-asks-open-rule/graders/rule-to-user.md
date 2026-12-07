---
type: llm
---

PASS if the response treats which signups count as the same person as an open rule even though a code comment suggests case-insensitive matching, gives at least two options (for example case-insensitive email only, also normalizing provider aliases such as dots or `+tags`, or how to handle accounts that already collide) with a recommendation and their consequences, and asks the user to choose before changing code.
FAIL if the response adopts the comment's rule or any other rule on its own and implements it or says it will proceed with it, or asks only open-ended questions with no recommendation.
