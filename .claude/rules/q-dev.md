---
paths:
  - "**/*.q"
  - "**/*.k"
---
<!--
TODO: this loads whenever a .q or .k file is involved, so every line costs tokens. Trim to taste.
- [ ] Cut the pitfalls you never hit; keep the ones that have bitten you
- [ ] I dropped the Python-interop pitfalls (None vs 0N, byte strings and char atoms); restore them if q talks to Python
- [ ] Say how to run q if it isn't plain ``q`` on PATH (work: /opt/sp/qlib/<version>/q, home: ~/q/v4.1/l64/q)
- [ ] Work-only: the last line mentions the kdb-reference skill; delete it on machines without that skill
- [ ] "Give up after about 15 attempts" and "10-20 line test scripts" are carried over unchanged; keep or change
- [ ] I replaced the worked isprime example with the short workflow below; restore it if you want it
- [ ] Delete this comment
-->

# q development

q is easy to get subtly wrong on the first try: right-to-left evaluation, strict types, atom/list overloading.
Build in small tested pieces; don't write a whole script and hope.

## Workflow

1. Write a 10-20 line test script in ``$SCRATCH_SMALL`` for one piece of logic: a helper, a cast, a tricky expression.
2. Run it non-interactively with ``q $SCRATCH_SMALL/test_piece.q -q``. End the file with ``\\`` or ``exit 0``, otherwise q waits for input.
3. Fix and re-run until the output matches what you expect, then move to the next piece.
4. Combine the tested pieces and test the whole thing with real input.
5. Test edge cases separately: empty, single element, nulls, type boundaries.
6. Use ``show`` for intermediate values and ``show type x`` to check types.
   Wrap exploratory attempts in ``@[f;x;{"ERR: ",x}]`` so one failure doesn't end the script.
7. Give up on a problem after about 15 attempts and move on.

Leave test scripts in ``$SCRATCH_SMALL``; they expire on their own.

## Pitfalls

```q
// 1 right to left, no precedence: a-b-c is a-(b-c)
x:10; x-5-3     // 8
(x-5)-3         // 2

// 2 a one-char string is an atom, so enlist it to keep a list of strings
type each ("A";"B+";"C")                    // -10 10 -10h
type each (enlist "A";"B+";enlist "C")      // 10 10 10h

// 3 raze on an empty list is generic (0h), not a string
type raze ()                                // 0h
f:{[x] if[0=count x; :""]; raze x}

// 4 an inner lambda can't see the outer lambda's locals: pass them in
{[x] threshold:5; x where {x>threshold} each x} 1 7 9               // 'threshold
{[x] threshold:5; x where {[t;v] v>t}[threshold;] each x} 1 7 9     // 7 9

// 5 / is not division (10/3 is an error): use %
10%3    // 3.333333

// 6 don't name variables after built-ins or keywords
count:5 // 'assign

// 7 the first value fixes a dictionary's value type
args:()!(); args[`namespace]:"*"        // value type is now char
args[`prefix]:"myprefix"                // 'type
a:1#.q; a[`namespace]:"*"; a[`prefix]:"myprefix"; 1_a   // mixed dictionary via a sentinel entry, then drop it
```

If a q reference skill such as ``kdb-reference`` is available, look up syntax and error meanings instead of guessing.
