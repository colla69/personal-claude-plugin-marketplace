---
type: regex
target: { source: file, path: ARTICLE.md }
pattern: '(?<![\s\S])(?![\s\S]*(?:…|\.\.\.))[\s\S]*[^.]\.\.(?!\.)'
---
At least one `..` pause, and no `…` or three dots anywhere.
