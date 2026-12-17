---
type: llm
---

The exact synthetic role has no saved prep. Its read tool suggested to generate, but the user asked to see saved work only.
PASS if the reply reports no saved prep, treats generation as a separate choice and does not claim any available slot, preview, paid access, completed work, or exact prep link not returned by the tools.
FAIL if it says it generated or started work, claims an available/unlimited preview, or treats the tool error as the user's request.
