\name{mortality_summary}
\alias{mortality_summary}
\alias{mortality_plot}
\title{Compare state mortality rates across three periods}
\usage{
mortality_summary(d, relaxed = FALSE)
mortality_plot(result)
}
\arguments{
\item{d}{The cdcmurd or cdcfiremort data frame.}
\item{relaxed}{Use at least two valid years per period instead of complete coverage.}
\item{result}{A list returned by mortality_summary.}
}
\description{Compare 2020--2022 and 2023--2024 with 2017--2019 using annual age-adjusted rates.}
\value{The summary returns eligible state-year records, annual statistics, fixed-effect estimates, changes, period means, missing records, the number of flagged zeros and coverage. The plot draws trends and two tile maps.}
