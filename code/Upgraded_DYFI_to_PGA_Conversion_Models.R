
## ========================================================================
## Upgraded DYFI-to-PGA Conversion Models
## ========================================================================

# These functions implement the upgraded bilinear DYFI-to-PGA conversion
# models developed in this study.
#
# Separate model coefficients are provided for:
#   1. 1-km geocoded DYFI data
#   2. ZIP-code-based DYFI data
#
# The models estimate ln(PGA) as a function of Modified Mercalli Intensity
# (MMI), with optional predictors including rupture distance (Rrup),
# earthquake magnitude (M), and Vs30.
#
# The bilinear MMI relationship is continuous at the breakpoint bd.
# The intercept of the upper-intensity branch is calculated as:
#
#   b0 = a0 + (a1 - b1) * bd
#
# Model forms:
#   Model 1: MMI
#   Model 2: MMI + ln(Rrup) + Magnitude
#   Model 3: MMI + ln(Vs30)
#   Model 4: MMI + ln(Rrup) + Magnitude + ln(Vs30)
#
# Inputs:
#   mmi  = Modified Mercalli Intensity
#   rrup = rupture distance (km)
#   mag  = earthquake magnitude
#   vs   = Vs30 (m/s)
#
# Output:
#   PGA (g).


## ========================================================================
## 1-km Geocoded DYFI Models
## ========================================================================

# Model 1: MMI only

model_1_geo <- function(mmi, a0 = -8.290, a1 = 1.041 ,
                   bd = 4.345, b1 = 0.707){
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi, b0 + b1 * mmi))
}

# Model 2: MMI + Rrup + Magnitude

model_2_geo <- function(mmi, a0 = -6.464, a1 = 0.482 ,
                   bd = 4.345, b1 = 0.020, 
                   rrup, c = -1.144,
                   mag, d = 0.940) {
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi + c * log(rrup) + d * mag,
         b0 + b1 * mmi  + c * log(rrup) + d * mag))
}

# Model 3: MMI + Vs30

model_3_geo <- function(mmi, a0 = -5.710, a1 = 1.023 ,
                      bd = 4.345, b1 = 0.714, 
                      vs, v =  -0.423) {
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi +  v * log(vs),
         b0 + b1 * mmi + v * log(vs)))
}

# Model 4: MMI + Rrup + Magnitude + Vs30

model_4_geo <- function(mmi, a0 = -4.302, a1 = 0.469 ,
                   bd = 4.345, b1 = 0.029, 
                   rrup, c = -1.139, 
                   mag, d = 0.935,
                   vs, v = -0.355) {
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi + c * log(rrup) + d * mag +  v * log(vs),
         b0 + b1 * mmi  + c * log(rrup) + d * mag + v * log(vs)))
}

## ========================================================================
## ZIP-Code-Based DYFI Models
## ========================================================================

# Model 1: MMI only

model_1_zip <- function(mmi, a0 = -9.459, a1 = 1.383 ,
                      bd = 4.413, b1 = 0.563){
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi, b0 + b1 * mmi))
}

# Model 2: MMI + Rrup + Magnitude

model_2_zip <- function(mmi, a0 = -7.097, a1 = 0.733 ,
                      bd = 4.413, b1 = 0.028, 
                      rrup, c = -1.048,
                      mag, d = 0.819) {
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi + c * log(rrup) + d * mag,
         b0 + b1 * mmi  + c * log(rrup) + d * mag))
}

# Model 3: MMI + Vs30

model_3_zip <- function(mmi, a0 = -5.670, a1 = 1.349 ,
                      bd = 4.413, b1 = 0.587, 
                      vs, v =  -0.620) {
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi +  v * log(vs),
         b0 + b1 * mmi + v * log(vs)))
}

# Model 4: MMI + Rrup + Magnitude + Vs30

model_4_zip <- function(mmi, a0 = -4.022, a1 = 0.715 ,
                     bd = 4.413, b1 = 0.057, 
                     rrup, c = -1.033, 
                     mag, d = 0.805,
                     vs, v = -0.507) {
  
  b0 <- a0 + (a1 - b1)*bd
  
  exp(ifelse(mmi < bd, a0 + a1 * mmi + c * log(rrup) + d * mag +  v * log(vs),
         b0 + b1 * mmi  + c * log(rrup) + d * mag + v * log(vs)))
}

# Example:
# ln_pga <- model_4_geo(
#   mmi  = 5,
#   rrup = 20,
#   mag  = 6.0,
#   vs   = 760
# )
#
# pga <- ln_pga
