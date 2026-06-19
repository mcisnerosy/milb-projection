library(baseballr)
library(dplyr)
mlb_data_2915 <- bref_daily_batter("2016-04-02", "2016-11-03")
write.csv(mlb_data_2915, "data/raw/mlb_batting_stats/mlb_dailybatter-2016.csv")
