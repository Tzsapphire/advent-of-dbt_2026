# Advent of dbt

Advent of dbt is a December 2026 puzzle calendar for people who already know dbt basics. Each weekday from December 1 to 16 brings a short story and a two-part challenge that teaches one feature of dbt v2, in this one dbt project, which grows a little every day. Everything runs locally on DuckDB.

**The puzzles are on the website: https://dbt-labs.github.io/advent-of-dbt/.** Start with its [Start here](https://dbt-labs.github.io/advent-of-dbt/start-here.html) page.

## Get started
first crumb 
noticed

using state selection to fish out models that changed overnight,
```
dbt ls --select state:modified --state last_night --resource-type model
changed to dbt ls --select state:modified.macros --state last_night --resource-type model to know the macros that changed
``` 


found a set of models changed and macros were added to them which caused the chznge.

first crumb asks to find the macro that caused the changes: cents_to_dollars macro


Next: build only what changed, 

dbt build --select state:modified+ --state last_night

after a failiure, just run dbt retry, to only build what failed

crumb 2: how many models dbt retry builds.

it is usually called 'succeeded', not pass or fail
counted 4 models that were rebuilt


print the card for the  counter: just building a model
```
dbt show --inline "select line from {{ ref('golden_jaffle') }} order by line_number"
```

### What we just did
You compared the project with a saved manifest and selected only what changed. A model is modified when its own code or config changes, but also when a macro it uses changes, even if nobody touched the model: the sub-selectors told you which kind of change picked each one. Then you built what changed and everything downstream of it. On a project with hundreds of models, that's the difference between minutes and hours, and it's what CI does on every pull request.

When the build failed, you fixed the one model and ran dbt retry, which picked up from the failure instead of starting again. Then the whole project passed the gate, the rulebook and every test, without rebuilding anything: twelve days of features, all green.

### Go further
- The sub-selectors are for understanding a change, for example to list the models whose logic changed so you can check their data before a review. To decide what to build, in CI and in jobs, keep state:modified: it covers every kind of change, and a sub-selector on its own would skip some. Try it with El-hayass's version change: both versions of recipe_dahtah are in state:modified, but in none of .body, .configs, .macros, .relation or .contract.
- Change a seed, say a line of seeds/philly/philly_cawd.csv, and list state:modified+ again: a seed change reaches every model built on it.
- dbt retry only repeats the last run. To choose for yourself, the result: selector reads the results of a previous run: dbt build --select result:error+ result:skipped+ --state target builds what failed or was skipped last time, and what's downstream of it.
- Run dbt lint on the whole project, as on day 2. Which findings would you fix, and which rules would the shop rule out?
- Save tonight's state for tomorrow: dbt parse --target-path tonight writes the manifest that the next --state can compare with.

## License

[Apache 2.0](LICENSE)
