## Resubmission
This is a resubmission addressing the request from the CRAN Team regarding Internet resources policy and pretest feedback:
* Resolved the Debian pretest NOTE (`Could not resolve hostname [www.isdayoff.ru]`): removed the external link to `www.isdayoff.ru` from documentation, vignette, and NEWS.md to prevent DNS resolution failures on CRAN build systems.
* Fixed the previous OpenBLAS error on CRAN (version 0.7.7 failed during vignette building due to `SSL connect error` to `isdayoff.ru`):
  - Changed options setup chunk in `tpr_intro.Rmd` vignette to `eval=FALSE` so vignette building does not perform remote network requests.
  - Ensured the package fails gracefully with an informative message if the Internet resource (isDayOff API) is not available or encounters errors, without issuing check warnings or errors.
  - Wrapped HTTP GET requests in `tryCatch()` with a 5-second timeout and replaced `warning()` with `message()`.
  - Removed interactive prompt for package installation in `check_dayoffs()`.
  - Wrapped examples in `check_dayoffs.Rd` in `\donttest{}`.
* Added a comprehensive unit test suite using `testthat` (3rd edition) covering all functions, methods, and operators (235 tests).
* Fixed S3 methods `seq.tpr`, `first_workday`, `last_workday`, `first_weekend`, `last_weekend`, `workdays_length`, `weekends_length` and binary operator `%.in%`.

## Test environments
* local Windows 11 x64, R 4.4.2
* win-builder (devel and release)

## R CMD check results

0 errors | 0 warnings | 0 notes
