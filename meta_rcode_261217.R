install.packages(c("meta", "metafor"))
library(meta)
library(metafor)


#이분형 자료

data(Fleiss1993bin)
View(Fleiss1993bin)

m.RR <- metabin(
  d.asp, n.asp,
  d.plac, n.plac,
  studlab = study,
  data = Fleiss1993bin,
  sm = "RR",
  method = "Inverse",
  common = TRUE,
  random = FALSE
)
summary(m.RR)
forest(m.RR)

m.both <- metabin(
  d.asp, n.asp,
  d.plac, n.plac,
  studlab = study,
  data = Fleiss1993bin,
  sm = "RR",
  method = "Inverse",
  common = TRUE,
  random = TRUE,
  method.tau = "REML"
)
summary(m.both)
forest(m.both)

m.or <- metabin(
  d.asp, n.asp,
  d.plac, n.plac,
  studlab = study,
  data = Fleiss1993bin,
  sm = "OR",
  method = "Inverse",
  common = TRUE,
  random = TRUE,
  method.tau = "REML"
)
forest(m.or)


#연속형 자료

data(Fleiss1993cont)

m.MD <- metacont(
  n.psyc, mean.psyc, sd.psyc,
  n.cont, mean.cont, sd.cont,
  studlab = study,
  data = Fleiss1993cont,
  sm = "MD",
  common = TRUE,
  random = TRUE,
  method.tau = "REML"
)
forest(m.MD)

m.SMD <- metacont(
  n.psyc, mean.psyc, sd.psyc,
  n.cont, mean.cont, sd.cont,
  studlab = study,
  data = Fleiss1993cont,
  sm = "SMD",
  method.smd = "Hedges",
  common = TRUE,
  random = TRUE,
  method.tau = "REML"
)
forest(m.SMD)



#############이질성 조사############

library(metafor)
data(dat.bcg)
View(dat.bcg)

m.bcg <- metabin(
  event.e = tpos,
  n.e = tpos + tneg,
  event.c = cpos,
  n.c = cpos + cneg,
  studlab = author,
  data = dat.bcg,
  sm = "RR",
  method = "Inverse",
  common = TRUE,
  random = TRUE,
  method.tau = "REML"
)
summary(m.bcg)
forest(m.bcg)

m.sub <- update(
  m.bcg,
  subgroup = alloc
)
forest(m.sub)

forest(
  m.sub,
  subgroup.name = "Allocation method",
  test.subgroup = TRUE
)

m.reg <- metareg(
  m.bcg,
  ~ ablat
)
summary(m.reg)

bubble(
  m.reg,
  xlab = "Absolute latitude",
  ylab = "Log risk ratio"
)

m.PI <- update(
  m.bcg,
  prediction = TRUE
)
forest(m.PI)


############민감도 분석############

m.inf <- metainf(
  m.bcg,
  pooled = "random"
)
forest(m.inf)

# 무작위 배정 연구만 분석
m.rand <- update(
  m.bcg,
  subset = alloc == "random"
)
summary(m.rand)
forest(m.rand)

############비보고 비뚤림############

# Funnel plot
funnel(m.bcg)

# Contour-enhanced funnel plot

funnel(m.bcg, random = TRUE,
       level = 0.95, contour = c(0.9, 0.95, 0.99),
       col.contour = c("darkgreen", "green", "lightgreen"),
       lwd = 2, cex = 2, pch = 16, studlab = TRUE, cex.studlab = 1)
legend("topright",
       c("0.1 > p > 0.05", "0.05 > p > 0.01", "< 0.01"),
       fill = c("darkgreen", "green", "lightgreen"))


# Begg's test
metabias(m.bcg, method.bias = "Begg")

# Egger's test
metabias(m.bcg, method.bias = "Egger")


#Trim-and-fill
tf <- trimfill(m.bcg)
summary(tf)

funnel(m.bcg)
funnel(tf)


