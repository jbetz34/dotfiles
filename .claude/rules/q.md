---
paths:
  - "**/*.q"
  - "**/*.k"
---

# q style
Match style with the existing style in a file or project. Where there is no consistent style, defer to my style
## comments
- Make succinct qdoc style comments for any non-obvious function
- Comments should start with a double forward slash followed by a space '// '
- Never refer to code that used to exist, only things as they currently are
- One sentence per line, don't wrap at an arbitrary width. Break a long sentence into separate concepts. Several short sentences can share a line if they fit
- No period at the end of a comment line
- No exact timings or failure frequencies, even if its the reason we made a change. Prefer broad explanations in this case

example (more comments than I would normally use, but it's illustritive of the different types of comments I make)
```
// This is where I describe what the function does
// @param x {long} variable description
// @return {long} return description
func:{[x]
  // sometimes i'll put a comment here, but not all the time
  a:x+5; // for quick comments

  // some section of the code that deserves it's own reasoning or description
  b:`long$7&sin a;
  // I typically don't like to sandwich my comments like this, I feel they get overlooked
  c:6;
 };
```
