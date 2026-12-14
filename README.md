# Serenity BDD: "% Pass" exceeds 100% for a Scenario Outline with multiple Examples blocks

Minimal reproduction based on [serenity-cucumber-starter](https://github.com/serenity-bdd/serenity-cucumber-starter)
(Serenity 5.4.3 with the Cucumber version it requires; the starter itself is on 5.3.8; same JUnit version, same `serenity-maven-plugin` + `single-page-html` setup,
same `CucumberTestSuite` runner style and parallel execution settings). The web/screenplay parts are removed.

## Environment

- Serenity BDD 5.4.3 (`serenity-core`, `serenity-cucumber`, `serenity-maven-plugin`, `serenity-single-page-report`)
- Cucumber 8.1.0, JUnit Platform 6.0.3
- JDK: Temurin 25.0.5.1 (also set `maven.compiler.release` 17)
- Maven 3.10.3, Windows

## Feature under test (`src/test/resources/features/outline.feature`)

A Scenario Outline with two `Examples` blocks (the second tagged `@Optional`) and one plain scenario.
The example `fails` fails on purpose, so the build is expected to fail.

## Steps to reproduce

1. `mvn clean verify`
   - Expected: 6 tests run, 1 failure (`Validation of fails`). The build fails because of this intentional failure.
     The Serenity report is still generated in `target/site/serenity`.
2. Open `target/site/serenity/index.html`. The dashboard is correct: 83% pass / 17% fail.
3. On the dashboard, click **Failed Test Cases** (or "Failed Scenarios"), or open any other filtered result page
   (e.g. a duration filter such as "Duration Under 1 Second").
4. Open the **Functional Coverage Details** tab, table **Features**.
   - Row `Outline repro` shows **% Pass = 400%** (Test Cases = 1, Scenarios = 1).
   - On duration-filtered pages the same row shows **350%** (Test Cases = 2, Scenarios = 6).

Quick check from the command line (lists every percentage cell in the generated report):

```
grep -rhoE '<td>[0-9.]+%</td>' target/site/serenity | sort | uniq -c
```

### Variant: exclude the `@Optional` examples

`mvn clean verify -Dcucumber.filter.tags="not @Optional"`

Now 6 tests run, 2 skipped, 1 failure. `index.html` shows 75% pass / 25% fail (correct), but the same filtered pages
show **200%** (1 / 1) and **175%** (2 / 4).

## Observations

- `index.html` and `serenity-summary.html` contain no value above 100%.
- The invalid values only occur in the `Functional Coverage Details > Features` table of the filtered result pages.
- Values grow with the number of examples, e.g. 1/1 gives 400% (4 test cases in the outline) and 200% when 2 are skipped.
- `summary.txt` reports `Passed: 1, Failed: 1` while the dashboard reports 3 passed / 1 failed (outline examples are counted as one entry).
