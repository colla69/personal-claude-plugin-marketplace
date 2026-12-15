---
type: regex
target: { source: file, path: ARTICLE.md }
pattern: '(?<![\s\S])(?![\s\S]*(?:^|\n)#+ *(?:[Cc]onclusion|[Ss]ummary|[Ff]inal [Tt]houghts))'
---
No closing heading that sums up.
