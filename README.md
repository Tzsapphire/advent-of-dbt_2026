# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started

Day 6:


The dbt project evaluator package ( Home - dbt_project_evaluator )

Contains several checks that are aligned with dbt Labs best practices for dbt projects. They cover several areas of your project including : Modeling, Testing, Documentation, Structure, Performance and Governance. 
Unlike checks, usign the dbt project evaluator checks only report the checks but dont stop the build. 

For the first question: 

⇒ How many of the Guild's rules does the shop break? In other words, how many checks found something?

Crumb 1: a number, the count of checks that found something. (Don't use the line at the end, Finished 'check' with … warnings. It counts other warnings too.)

Answer is   10, 
have to count the checks that didnt pass

![models_not_pass_checks](models-check.png)

![models-and-violations](models-violations.png)



She gives three rulings:

- The intern's folder is being retired, so there is no point inspecting it.
- This shop keeps plain names and a flat layout, so the structure rules (names, folders and directories) don't apply.
- The shop's sources are seed files, which never get any fresher, so the check that asks for source freshness doesn't apply.

Apply the three rulings to the package, in dbt_project.yml, and nothing else. The package documents how to exclude paths and how to disable checks. Then run dbt check again. Count before you fix any of the findings that are left.




![exclude-checks-from-pckg-evaluator](image.png)

```

#disabling intern folder
vars:
  exclude_paths_from_project: ["models/intern/"]

# disable all the checks from a category

checks:
  dbt_project_evaluator:
    structure:
      # disable all the checks from a category
      +enabled: false
    testing:
      # disable a single check
      fct_sources_without_freshness:
        +enabled: false
```


Crumb 2: a number, the total of the violations that are left after the three rulings. This time count the violations, not the checks: add up the N of each found with N violation(s) line.
Soln= 9


A test is not the only way to deal with a finding. Take one of the primary-key tests you added out again, and instead accept that finding with an exception, using the dbt_project_evaluator_exceptions variable. Read how in the package's documentation on exceptions. The finding goes away, but dbt check now reports something else. What, and why?
Make one category blocking: set +severity: error on testing and see dbt build stop on a missing test.
Run dbt check fct_test_coverage and read what the coverage rows measure.
Read the package documentation.
Did dbt deps warn you about AiProviderUnset in Part 1? dbt found agent skills in the package. A skill is a set of instructions that a coding agent (Claude Code, Cursor, Codex...) reads when your request matches it. This package ships three: using-dbt-project-evaluator (run the checks, change thresholds, add exceptions, run them in CI), fixing-dbt-project-evaluator-violations (fix what dbt check reports, one rule at a time) and migrating-dbt-project-evaluator-to-v2 (move a project from version 1). dbt installs them only once it knows which agent you use. Try dbt deps --ai-provider claude: it copies them into .claude/skills/ (cursor, codex and the others use .agents/skills/). To keep the setting, put ai_provider under flags: in dbt_project.yml. Then open a SKILL.md file to see what your agent would be told. The skills are new files that git doesn't track, so the next day's git clean -fd deletes them, and dbt deps puts them back.
## Support

This project is provided as-is, without SLAs, and is maintained on a best-effort basis. To report a problem or ask a question, open an issue. To report a security vulnerability, follow the [dbt Labs security policy](https://github.com/dbt-labs/.github/blob/main/SECURITY.md) and do not use a public issue.

## License

[Apache 2.0](LICENSE)
