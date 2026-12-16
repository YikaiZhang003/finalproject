# Analyze each outcome independently before pairing jurisdictions.
mortality_summary <- function(d, relaxed = FALSE) {
  d <- d[d$YEAR %in% 2017:2024, ]
  state <- toupper(sub(".*[/]([a-z]+)[.]html$", "\\1", d$URL))
  stopifnot(setequal(state, c(datasets::state.abb, "DC")), all(table(state, d$YEAR) == 1),
            nrow(d) == 408)
  counts <- intersect(names(d), c("Deaths", "Deaths."))
  stopifnot(length(counts) == 1)
  x <- data.frame(state, year=d$YEAR, rate=d$Death.Rate, deaths=d[[counts]])
  x$period <- cut(x$year, c(2016,2019,2022,2024),
                  labels=c("2017-19","2020-22","2023-24"))
  invalid <- with(x, !is.na(rate) & rate == 0 & deaths > 0)
  x$rate[invalid] <- NA
  coverage <- with(x, table(state, period, useNA="no"))
  good <- subset(x, !is.na(rate))
  valid <- with(good, table(factor(state, levels=rownames(coverage)), period))
  keep <- rownames(coverage)[rowSums(valid >= (if (relaxed) 2 else coverage)) == 3]
  z <- subset(good, state %in% keep)
  means <- with(z, tapply(rate, list(state, period), mean))
  delta <- sweep(means[,2:3], 1, means[,1])
  fit <- stats::lm(rate ~ period + factor(state), data=z)
  se <- sqrt(diag(sandwich::vcovCL(fit, cluster=z$state, type="HC1")))[2:3]
  b <- unname(stats::coef(fit)[2:3])
  width <- unname(se) * stats::qt(.975, length(keep)-1)
  estimates <- data.frame(period=colnames(delta), n=length(keep),
    median=apply(delta, 2, stats::median), Q1=apply(delta,2,stats::quantile,.25),
    Q3=apply(delta,2,stats::quantile,.75), adjusted=b, lower=b-width, upper=b+width,
    row.names=NULL)
  annual <- do.call(rbind, lapply(split(z,z$year), function(a)
    data.frame(year=a$year[1], n=nrow(a), deaths=sum(a$deaths),
               mean_rate=mean(a$rate), median_rate=stats::median(a$rate))))
  list(records=z, annual=annual, estimates=estimates, delta=delta, means=means,
       missing=subset(x,is.na(rate)), zeros=sum(invalid), coverage=valid)
}

mortality_plot <- function(result) {
  # Approximate state positions, including Alaska, Hawaii and DC.
  grid <- c("AK . . . . . . . . . . ME",
            ". . . . . . . . . VT NH .",
            "WA ID MT ND MN WI . MI NY MA RI .",
            "OR NV WY SD IA IL IN OH PA NJ CT .",
            "CA UT CO NE MO KY WV VA MD DE . .",
            ". AZ NM KS AR TN NC SC DC . . .",
            ". . . OK LA MS AL GA . . . .",
            "HI . . TX . . . . FL . . .")
  key <- unlist(strsplit(grid, " "))
  stopifnot(setequal(key[key!="."], c(datasets::state.abb,"DC")), sum(key!=".")==51)
  x <- (seq_along(key)-1) %% 12
  y <- 7 - (seq_along(key)-1) %/% 12
  old <- graphics::par(no.readonly=TRUE)
  on.exit(graphics::par(old))
  graphics::layout(matrix(c(1,1,2,3,4,4),3,byrow=TRUE),heights=c(1,.95,.23))
  graphics::par(mar=c(2.5,4,2,1),las=1, family="sans")
  a <- result$annual
  graphics::plot(a$year,a$mean_rate,type="n",xaxt="n",xlab="",ylab="",bty="n",
                 main="Mean age-adjusted rate per 100,000",cex.main=1)
  graphics::axis(1,at=a$year,cex.axis=.84)
  graphics::abline(h=graphics::axTicks(2),col="#e0e6eb")
  graphics::abline(v=c(2019.5,2022.5),lty=3,col="grey60")
  graphics::lines(a$year,a$mean_rate,type="o",pch=19,lwd=2,col="#126860")
  graphics::par(mar=c(0,.2,2,.2))
  cols <- c("#9ecae1","#f3f1ec","#ffcd9c","#ed8c58","#a1382e","grey82")
  labs <- c("< -0.5","-0.5 to <0.5","0.5 to <2","2 to <4","4 or more","Excluded")
  for(j in 1:2){
    v <- result$delta[match(key,rownames(result$delta)),j]
    k <- findInterval(v,c(-.5,.5,2,4))+1
    k[is.na(k)] <- 6
    i <- key!="."
    graphics::plot.new()
    graphics::plot.window(c(-.5,11.5),c(-.5,7.5),asp=1)
    graphics::title(paste(colnames(result$delta)[j],"minus 2017-19"),cex.main=.92)
    graphics::rect(x[i]-.48,y[i]-.48,x[i]+.48,y[i]+.48,col=cols[k[i]],border=NA)
    graphics::text(x[i],y[i],key[i],cex=.68,col=ifelse(k[i]==5,"white","#122637"))
  }
  graphics::par(mar=rep(0,4))
  graphics::plot.new()
  graphics::legend("center",legend=labs,fill=cols,border=NA,bty="n",horiz=TRUE,cex=.77)
}
