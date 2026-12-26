\name{custom_day_offs}
\alias{custom_day_offs}
\title{
Get custom day offs of a period
}
\description{
Get the custom day offs from a timeperiod or a date vector. You can set custom day offs with the option \code{timeperiodsR.custom_day_offs} or the system variable \code{TPR_CUSTOM_DAY_OFFS}.
}
\usage{
custom_day_offs(x)
}
\arguments{
  \item{x}{tpr object or date vector}
}
\value{Vector of dates}
\author{
Alexey Seleznev
}

\examples{
old <- options(timeperiodsR.custom_day_offs = "2019-09-11")
custom_day_offs(custom_period("2019-09-09", "2019-09-15"))
options(old)
}
