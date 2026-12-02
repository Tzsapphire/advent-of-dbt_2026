# Day 02 — Advent of dbt 2026

## Challenge Overview



## Commands Used

```bash
dbt format
dbt lint models/intern
dbt lint models/intern --fix
dbt build --static-analysis strict
```

## Results

Crumb 1: the number of files dbt format changed = 10

Crumb 2: Crumb 2: the number of errors the first lint reports (after formatting, before you fix anything).

11 warnigns 23 errors, answer 23

## Key Learnings

- 
- 
- 

dbt lint to fix linting 

dbt lint --fix models/intern

--fix rewrites the files, so read the result before you trust it (git diff or your editor's source-control panel shows every change). You're done when dbt lint models/intern reports no errors and dbt build --static-analysis strict is still green.

## Challenges Encountered

Challenges Encountered

learnt to use git diff --stat
shows you the differences in the modificiations 

## Concepts Covered

- SQL formatting
- SQL linting
- Static analysis
- Column reference qualification
- Reviewing automated changes with Git

## Status

Optional tasks pending

NOTE
--fix left some warnings. Fix a few by hand and see why dbt doesn't change those automatically.
Run dbt format --check again now that everything is formatted. It passes. It exits with an error whenever a file would be reformatted, which is how you'd enforce formatting in CI.

--to do:
fix the errors left: most of those errors are ones you hae to fix yourself, 

e.g warning: [ReferenceNotQualified (dbt0170)]: Reference '*' should be qualified if select has more than one referenced table/view. [RF02].
  --> models/intern/intern_store_summary.sql:1:8
(the column to be used inthe sbquery snt specified, need to be modified, which I updated )