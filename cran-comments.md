## Resubmission
This is a resubmission addressing the request from the CRAN Team regarding Internet resources policy:
* Ensure package fails gracefully with an informative message if the Internet resource (isDayOff API) is not available or encounters errors, without issuing check warnings or errors.
* Wrapped HTTP GET requests in `tryCatch()` with a 5-second timeout and replaced `warning()` with `message()`.
* Removed interactive prompt for package installation in `check_dayoffs()`.
* Wrapped examples in `check_dayoffs.Rd` in `\donttest{}`.
* Changed options setup chunk in `tpr_intro.Rmd` vignette to `eval=FALSE` to avoid triggering remote API requests during vignette building.
* Added a comprehensive unit test suite using `testthat` (3rd edition) covering all functions, methods, and operators.
* Fixed S3 methods `seq.tpr`, `first_workday`, `last_workday`, `first_weekend`, `last_weekend`, `workdays_length`, `weekends_length` and binary operator `%.in%`.

## Test environments
* local Windows 11 x64, R 4.4.2
* win-builder (devel and release)

## R CMD check results

0 errors | 0 warnings | 0 notes
