setwd("C:/Users/jjimc/Dropbox/강의/강원대강의/261217/sample date")

install.packages("haven")
library(haven) #SPSS 파일 불러오기 위해

source("process.R")

db1 <- read_sav("pmi.sav")
head(db1)

process(
  data = db1,
  y = "reaction",
  x = "cond",
  m = "pmi",
  model = 4,
  conf = 95,
  seed = 1216,
  boot = 5000,
  total = 1
)

process(
  data = db1,
  y = "reaction",
  x = "cond",
  m = c("import","pmi"),
  model = 4,
  conf = 95,
  seed = 1216,
  boot = 5000,
  total = 1
)

process(
  data = db1,
  y = "reaction",
  x = "cond",
  m = c("import","pmi"),
  model = 6,
  conf = 95,
  seed = 1216,
  boot = 5000,
  total = 1
)

db2 <- read_sav("estress.sav")
head(db2)

process(
  data = db2,
  y = "withdraw",
  x = "estress",
  m = "affect",
  model = 4,
  cov = c("ese", "sex", "tenure"),
  conf = 95,
  seed = 1216,
  boot = 5000,
  total = 1
)

