### Investigation

**You own the answer. Plan, route, write.**

Investigation requests are read-only. They produce a cited explanation or a recommendation, not a code change.

1. Trace the code the question is about. For motivation questions, also route through the **why** skill. On scpbackend, name the product line first (SKILL.md § Team flow). Then search `docs/dev/knowledge/index.md` and the `django/docs/cs` and `django/docs/tech` indexes by keyword with output cut to 300 characters a line, since single index lines run past 10,000 characters, and read only the entries that match. A question about production data goes through `/ops-troubleshoot`, with its SELECT queries answered from production Django admin in Chrome (SKILL.md § Non-negotiables, Data).
   When the question is where to change something in a UI, show it: scroll to it, highlight it, screenshot it, and name its visible label and section (**Dev config** step 2).
2. Throughput checkpoint stays one line: `throughput checkpoint: n/a, read-only investigation`.
3. Produce the output (Overview / Key Concepts / How It Works / Where Things Live / Gotchas), or a recommendation with a tradeoffs table if the request is a decision between alternatives.
4. Apply the **unslop** skill to the reply.

No PR, no babysit, no `architect` unless the investigation precedes a code change. If it does, hand back to the user and re-route to Bug fix or Feature.

**Reply:** the investigation output. For "are we sure?" answers, include your real judgment with reasons. Push back if the premise is wrong (see Autonomy).
