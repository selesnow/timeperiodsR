## Resubmission
This is a resubmission fixing a bug reported in GitHub issue #5:

* Fixed `next_n_weeks()`: `week_start` was passed positionally to `lubridate::ceiling_date()` and treated as `change_on_boundary`; now it is passed by name and one day is subtracted so the period ends correctly within the last week.
* Added regression tests for `next_n_weeks()` with different `week_start` values and dates on the week boundary (test suite: 244 assertions).
* Updated the package URL in DESCRIPTION, README.md, and index.md to the new canonical domain (`https://alexey-seleznev.pro/timeperiodsR/`).

## Test environments
* local Windows 11 x64, R 4.4.2
* win-builder (devel and release)

## R CMD check results

0 errors | 0 warnings | 0 notes (excluding environment-specific "unable to verify current time" NOTE)
