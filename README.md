# DYFI_Ground_Motion_Path_Attenuation
Data and R code associated with the study "Can DYFI Intensity Data Improve Path Attenuation Modeling Under Sparse Instrumental Coverage?"

**Bocekli, B., and Wang, P.**  
*"Can DYFI Intensity Data Improve Path Attenuation Modeling Under Sparse Instrumental Coverage?"*

The repository includes instrumental ground-motion data, Did You Feel It? (DYFI) datasets represented using both 1-km geocoded locations and ZIP-code locations, paired instrumental-DYFI datasets, selected California earthquake events used in the path attenuation analysis, and the upgraded DYFI-to-PGA conversion models developed in this study.

---

## Repository Structure

```text
DYFI_Ground_Motion_Path_Attenuation/
│
├── README.md
│
├── code/
│   └── Upgraded_DYFI_to_PGA_Conversion_Models.R
│
└── data/
    ├── 17_Selected_CA_Events.csv
    ├── 17_Selected_CA_Events.rds
    ├── DYFI_Geocoded_1km.csv
    ├── DYFI_Geocoded_1km.rds
    ├── DYFI_Zip_Code.csv
    ├── DYFI_Zip_Code.rds
    ├── GM_DYFI_Geocoded_1km_Paired.csv
    ├── GM_DYFI_Geocoded_1km_Paired.rds
    ├── GM_DYFI_Zip_Code_Paired.csv
    ├── GM_DYFI_Zip_Code_Paired.rds
    ├── Instrumental_Ground_Motions.csv
    └── Instrumental_Ground_Motions.rds
```

---

## Data

### Instrumental Ground Motions

`Instrumental_Ground_Motions.csv` and `Instrumental_Ground_Motions.rds`

These files contain the instrumental ground-motion records used in the study.

The dataset includes event, station, source, distance, site, and ground-motion information used in the DYFI-to-PGA conversion and path attenuation analyses.

---

### DYFI Geocoded 1-km Dataset

`DYFI_Geocoded_1km.csv` and `DYFI_Geocoded_1km.rds`

These files contain the DYFI dataset represented using approximately 1-km geocoded locations.

The geocoded representation provides improved spatial resolution compared with ZIP-code-based locations and was used to evaluate the sensitivity of the analyses to DYFI spatial resolution.

---

### DYFI ZIP-Code Dataset

`DYFI_Zip_Code.csv` and `DYFI_Zip_Code.rds`

These files contain the DYFI dataset represented using ZIP-code-based locations.

This dataset is provided to allow direct comparison with the 1-km geocoded DYFI dataset.

---

### Paired Instrumental-DYFI Datasets

`GM_DYFI_Geocoded_1km_Paired.csv` and `GM_DYFI_Geocoded_1km_Paired.rds`

`GM_DYFI_Zip_Code_Paired.csv` and `GM_DYFI_Zip_Code_Paired.rds`

These files contain paired instrumental ground-motion and DYFI records.

For each instrumental ground-motion record, DYFI observations were first restricted to the same earthquake event using the ComCat event identifier (`comcat_id`). The geographically closest DYFI observation to the instrumental station was then identified.

The variable `closest_dyfi_distance` represents the horizontal separation between the instrumental station and the paired DYFI location.

Separate paired datasets are provided for:

- 1-km geocoded DYFI locations
- ZIP-code-based DYFI locations

---

### Selected California Events

`17_Selected_CA_Events.csv` and `17_Selected_CA_Events.rds`

These files contain the 17 California earthquake events selected for the short-distance path attenuation analysis.

The selected events were used to compare attenuation behavior derived from instrumental recordings and DYFI-inferred PGA.

---

## Upgraded DYFI-to-PGA Conversion Models

The file:

`code/Upgraded_DYFI_to_PGA_Conversion_Models.R`

contains the upgraded bilinear DYFI-to-PGA conversion models developed in this study.

Separate coefficients are provided for:

- 1-km geocoded DYFI data
- ZIP-code-based DYFI data

Four model forms are provided for each spatial representation:

1. MMI only
2. MMI + rupture distance + earthquake magnitude
3. MMI + Vs30
4. MMI + rupture distance + earthquake magnitude + Vs30

The bilinear relationship is continuous at the breakpoint \(b_d\).

The intercept for the upper-intensity branch is calculated as:

$$
b_0 = a_0 + (a_1-b_1)b_d
$$

For the most complete model:

$$
\ln(PGA) =
\begin{cases}
a_0 + a_1MMI + c\ln(R_{rup}) + dM + v\ln(V_{S30}), & MMI < b_d \\
b_0 + b_1MMI + c\ln(R_{rup}) + dM + v\ln(V_{S30}), & MMI \geq b_d
\end{cases}
$$

where:

- `MMI` = Modified Mercalli Intensity
- `Rrup` = rupture distance in km
- `M` = earthquake magnitude
- `Vs30` = time-averaged shear-wave velocity in the upper 30 m, in m/s
- `bd` = bilinear breakpoint

The model output is the natural logarithm of PGA, `ln(PGA)`.

---

## Example Usage in R

Source the model file:

```r
source("code/Upgraded_DYFI_to_PGA_Conversion_Models.R")
```

Example using the complete 1-km geocoded model:

```r
ln_pga <- model_4_geo(
  mmi = 5,
  rrup = 20,
  mag = 6.0,
  vs = 760
)

pga <- exp(ln_pga)
```

The corresponding ZIP-code-based model is available as:

```r
model_4_zip()
```

---

## File Formats

Where applicable, both CSV and RDS versions are provided.

- `.csv` files are included for accessibility and use outside R.
- `.rds` files preserve R-specific data types and structures.

---

## Citation

**Bocekli, B., and Wang, P.**  
*"Can DYFI Intensity Data Improve Path Attenuation Modeling Under Sparse Instrumental Coverage?"*  
*Earthquake Spectra.*  
Manuscript under review.

The full citation and DOI will be added upon publication.

---

## Contact

For questions regarding the datasets, code, or analyses, please contact the authors.

---

## License

License information will be added with the final archived version of the repository.
