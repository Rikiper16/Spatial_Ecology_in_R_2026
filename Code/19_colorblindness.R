#Code developed on Thur 3rd of December, presumably
#Taken from the "TEMP" file, which is oddly more complete than the counterpart
#Also, you will have to download cblindplot; procedure is in an email, but it's the same as for imageRy

# This code will solve colorblindness problems

library(terra)
library(imageRy)
library(cblindplot)

ndvirain <- im.import("NDVI_rainbow.png")

cblind.plot(ndvirain, cvd= "protanopia")
cblind.plot(ndvirain, cvd= "deuteranopia")
cblind.plot(ndvirain, cvd= "tritanopia")

setwd("~/Desktop")
# setwd("c://user/yourname/Desktop")

vini <- rast("vinicunca.jpg")
vini <- flip(vini)
plot(vini)

# copy paste the function cblind.plot() from:
# https://github.com/ducciorocchini/cblindplot/blob/main/R/cblind.plot.R

cblind.plot(vini, cvd="protanopia")

rb <- rast("rainbow.jpg ")
rb <- flip(rb)
plot(rb)

cblind.plot(rb, cvd="protanopia")
cblind.plot(rb, cvd="deuteranopia")
cblind.plot(rb, cvd="tritanopia")
