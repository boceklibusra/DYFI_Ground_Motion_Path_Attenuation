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

These files contain the instrumental ground-motion records used in this study, compiled from the NGA-West2, NGA-Subduction, NGA-East, and NGA-West3 databases.

The shared dataset includes the following variables:

| Variable | Description | Units |
|---|---|---|
| `motion_id` | Ground-motion record identifier | — |
| `event_id` | Event identifier | — |
| `station_id` | Station identifier | — |
| `path_id` | Source-to-site path identifier | — |
| `event_name` | Earthquake event name | — |
| `comcat_id` | USGS ComCat event identifier | — |
| `network_code` | Seismic network code | — |
| `station_code` | Seismic station code | — |
| `magnitude` | Earthquake magnitude | — |
| `vs30` | Time-averaged shear-wave velocity in the upper 30 m | m/s |
| `rjb` | Joyner-Boore distance | km |
| `rrup` | Rupture distance | km |
| `pga_rotd50` | RotD50 peak ground acceleration | g |

Due to redistribution restrictions associated with the original ground-motion databases, the complete source datasets are not redistributed in this repository.
All instrumental ground-motion recordings used in the study are included; however, only the essential variables required for the analyses presented in this paper are shared.

---

### DYFI Geocoded 1-km Dataset

`DYFI_Geocoded_1km.rds`

This file contain the DYFI dataset represented using approximately 1-km geocoded locations obtained from the USGS DYFI product endpoint.
> [!NOTE]
> **Because the full CSV file exceeds 25 MB limit, it is not included directly in this repository. The dataset can instead be provided separately upon request.**

Event-specific DYFI files were retrieved from the USGS DYFI product service. 
For each event, the corresponding ComCat event identifier and CDI index were used in the following format:

`https://earthquake.usgs.gov/product/dyfi/[comcat_id]/us/[cdi_idx]/cdi_geo_1km.txt`

The 1-km geocoded representation provides improved spatial resolution compared with the ZIP-code-based DYFI locations and was used to evaluate the sensitivity of the analyses to DYFI spatial resolution.

The original DYFI fields obtained from the USGS API include:

| Variable | Description | Units |
|---|---|---|
| `Geocoded_box` | Geocoded spatial unit identifier | — |
| `CDI` | Community Decimal Intensity | — |
| `N_responses` | Number of DYFI responses | count |
| `Hypo_distance` | Hypocentral distance | km |
| `Latitude` | Geocoded latitude | decimal degrees |
| `Longitude` | Geocoded longitude | decimal degrees |
| `Suspect` | USGS suspect-data indicator | — |
| `Standard_deviation` | Standard deviation of reported intensity | — |
| `City` | City associated with the geocoded location | — |
| `State` | State associated with the geocoded location | — |

The following variables were appended or calculated for use in this study:

| Variable | Description | Units |
|---|---|---|
| `comcat_id` | USGS ComCat event identifier matched to the instrumental ground-motion database | — |
| `cdi_idx` | CDI product index obtained from the USGS DYFI product endpoint | — |
| `rjb` | Joyner-Boore distance, calculated using the CCLD implementation available at https://github.com/bc88bc/P4CF | km |
| `rrup` | Rupture distance, calculated using the CCLD implementation available at https://github.com/bc88bc/P4CF | km |
| `magnitude` | Earthquake magnitude obtained from the instrumental ground-motion database | — |
| `Vs30` | Time-averaged shear-wave velocity in the upper 30 m, obtained using the Vs30 model described by Wang et al. (2020) | m/s |
| `PGA` | DYFI-inferred peak ground acceleration computed using the upgraded MMI-to-PGA conversion model, model_4_geo(mmi, rrup, mag, vs), developed in this study | g |

For the 1-km geocoded DYFI dataset, `PGA` was calculated using the geocoded-model coefficients and the following predictor variables:

`MMI`, `Rrup`, earthquake magnitude, and `Vs30`.

The corresponding function is:

`model_4_geo()`

located in:

`code/Upgraded_DYFI_to_PGA_Conversion_Models.R`

The provided conversion function applies the corresponding upgraded bilinear MMI-to-PGA relationship and returns PGA in units of `g`.


---

### DYFI ZIP-Code Dataset

`DYFI_Zip_Code.csv` and `DYFI_Zip_Code.rds`

These files contain the DYFI dataset represented using ZIP-code-based locations. Event-specific DYFI files were retrieved from the USGS DYFI product service.

For each event, the corresponding ComCat event identifier and CDI index were used in the following format:

`https://earthquake.usgs.gov/product/dyfi/[comcat_id]/us/[cdi_idx]/cdi_zip.txt`

The original DYFI fields obtained from the USGS API include:

| Variable | Description | Units |
|---|---|---|
| `ZIP.Location` | ZIP-code-based spatial location identifier | — |
| `CDI` | Community Decimal Intensity | — |
| `N_responses` | Number of DYFI responses | count |
| `Hypo_distance` | Hypocentral distance | km |
| `Latitude` | ZIP-code-based latitude | decimal degrees |
| `Longitude` | ZIP-code-based longitude | decimal degrees |
| `Suspect` | USGS suspect-data indicator | — |
| `Standard_deviation` | Standard deviation of reported intensity | — |
| `City` | City associated with the ZIP-code location | — |
| `State` | State associated with the ZIP-code location | — |

The following variables were appended or calculated for use in this study:

| Variable | Description | Units |
|---|---|---|
| `comcat_id` | USGS ComCat event identifier matched to the instrumental ground-motion database | — |
| `cdi_idx` | CDI product index obtained from the USGS DYFI product endpoint | — |
| `rjb` | Joyner-Boore distance, calculated using the CCLD implementation available at https://github.com/bc88bc/P4CF | km |
| `rrup` | Rupture distance, calculated using the CCLD implementation available at https://github.com/bc88bc/P4CF | km |
| `magnitude` | Earthquake magnitude obtained from the instrumental ground-motion database | — |
| `Vs30` | Time-averaged shear-wave velocity in the upper 30 m, obtained using the Vs30 model described by Wang et al. (2020) | m/s |
| `PGA` | DYFI-inferred peak ground acceleration computed using the upgraded MMI-to-PGA conversion model, model_4_zip(mmi, rrup, mag, vs), developed in this study | g |

For the ZIP-code-based DYFI dataset, `PGA` was calculated using the ZIP-code-model coefficients and the following predictor variables:

`MMI`, `Rrup`, earthquake magnitude, and `Vs30`.

The corresponding function is:

`model_4_zip()`

located in:

`code/Upgraded_DYFI_to_PGA_Conversion_Models.R`

The provided conversion function applies the corresponding upgraded bilinear MMI-to-PGA relationship and returns PGA in units of `g`.

---

### Paired Instrumental-DYFI Datasets

`GM_DYFI_Geocoded_1km_Paired.csv` and `GM_DYFI_Geocoded_1km_Paired.rds`

`GM_DYFI_Zip_Code_Paired.csv` and `GM_DYFI_Zip_Code_Paired.rds`

These files contain paired instrumental ground-motion and DYFI records.

For each instrumental ground-motion record, DYFI observations were first restricted to the same earthquake event using the ComCat event identifier (`comcat_id`). The geographically closest DYFI observation to the instrumental station was then identified.

The variable `closest_dyfi_distance` represents the horizontal separation between the instrumental station and the paired DYFI location. Only instrumental station–DYFI pairs with `closest_dyfi_distance < 2000 m` were retained in the paired dataset.

Separate paired datasets are provided for:

- 1-km geocoded DYFI locations
- ZIP-code-based DYFI locations

Each paired dataset includes variables from the instrumental ground-motion database, variables from the corresponding DYFI dataset (1-km geocoded or ZIP-code-based), and the calculated separation distance between each instrumental station and its paired DYFI location.

Variables obtained from the instrumental ground-motion database include:

| Variable | Description | Units |
|---|---|---|
| `motion_id` | Ground-motion record identifier | — |
| `event_id` | Event identifier | — |
| `station_id` | Station identifier | — |
| `path_id` | Source-to-site path identifier | — |
| `event_name` | Earthquake event name | — |
| `comcat_id` | USGS ComCat event identifier | — |
| `network_code` | Seismic network code | — |
| `station_code` | Seismic station code | — |
| `magnitude` | Earthquake magnitude | — |
| `vs30` | Time-averaged shear-wave velocity in the upper 30 m | m/s |
| `rjb` | Joyner-Boore distance | km |
| `rrup` | Rupture distance | km |
| `pga_rotd50` | RotD50 peak ground acceleration | g |

Variables obtained from the 1-km geocoded DYFI dataset include:

| Variable | Description | Units |
|---|---|---|
| `Geocoded_box` | Geocoded spatial unit identifier | — |
| `CDI` | Community Decimal Intensity | — |
| `N_responses` | Number of DYFI responses | count |
| `Hypo_distance` | Hypocentral distance | km |
| `Latitude` | Geocoded latitude | decimal degrees |
| `Longitude` | Geocoded longitude | decimal degrees |
| `Suspect` | USGS suspect-data indicator | — |
| `Standard_deviation` | Standard deviation of reported intensity | — |
| `City` | City associated with the geocoded location | — |
| `State` | State associated with the geocoded location | — |
| `cdi_idx` | DYFI CDI sequence number | — |

Variables obtained from the ZIP-coded DYFI dataset include:

| Variable | Description | Units |
|---|---|---|
| `ZIP.Location` | ZIP-code-based spatial location identifier | — |
| `CDI` | Community Decimal Intensity | — |
| `N_responses` | Number of DYFI responses | count |
| `Hypo_distance` | Hypocentral distance | km |
| `Latitude` | ZIP-code-based latitude | decimal degrees |
| `Longitude` | ZIP-code-based longitude | decimal degrees |
| `Suspect` | USGS suspect-data indicator | — |
| `Standard_deviation` | Standard deviation of reported intensity | — |
| `City` | City associated with the ZIP-code location | — |
| `State` | State associated with the ZIP-code location | — |
| `cdi_idx` | DYFI CDI sequence number | — |

The following variable was calculated during the pairing procedure:

| Variable | Description | Units |
|---|---|---|
| `closest_dyfi_distance` | Horizontal distance between the instrumental ground-motion station and its paired DYFI location | m |

---

### Selected California Events

`17_Selected_CA_Events.csv` and `17_Selected_CA_Events.rds`

These files contain the 17 California earthquake events selected for the short-distance path attenuation analysis.
Events were selected if they contained at least 30 instrumental ground-motion records and at least 30 DYFI reports within 30 km of the source. This selection yielded 17 events, all located in California, with moment magnitudes ranging from 3.6 to 6.69.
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

In the provided R functions, the exponential transformation is applied internally:

$$
\
PGA = \exp[\ln(PGA)]
\
$$

Therefore, the model functions directly return **PGA in units of g**.

Eight bilinear DYFI-to-PGA conversion functions are provided: four developed using the 1-km geocoded DYFI dataset and four developed using the ZIP-code-based DYFI dataset.

For each spatial representation, the models progressively incorporate additional predictor variables:

| Function | Function Inputs | Model Predictors | DYFI Representation |
|---|---|---|---|
| `model_1_geo(mmi)` | `mmi` | MMI | 1-km geocoded |
| `model_2_geo(mmi, rrup, mag)` | `mmi`, `rrup`, `mag` | MMI + `Rrup` + magnitude | 1-km geocoded |
| `model_3_geo(mmi, vs)` | `mmi`, `vs` | MMI + `Vs30` | 1-km geocoded |
| `model_4_geo(mmi, rrup, mag, vs)` | `mmi`, `rrup`, `mag`, `vs` | MMI + `Rrup` + magnitude + `Vs30` | 1-km geocoded |
| `model_1_zip(mmi)` | `mmi` | MMI | ZIP-code-based |
| `model_2_zip(mmi, rrup, mag)` | `mmi`, `rrup`, `mag` | MMI + `Rrup` + magnitude | ZIP-code-based |
| `model_3_zip(mmi, vs)` | `mmi`, `vs` | MMI + `Vs30` | ZIP-code-based |
| `model_4_zip(mmi, rrup, mag, vs)` | `mmi`, `rrup`, `mag`, `vs` | MMI + `Rrup` + magnitude + `Vs30` | ZIP-code-based |

Among the four models, `model_4_geo()` and `model_4_zip()` represent the most complete formulations because they include MMI, rupture distance, earthquake magnitude, and site condition.

---

## Example Usage in R

Source the model file:

```r
source("code/Upgraded_DYFI_to_PGA_Conversion_Models.R")
```

### Example 1: Apply the complete 1-km geocoded model to a sample dataset

```r
example_data <- data.frame(
  mmi  = c(3.8, 4.5, 5.2, 6.0, 6.7),
  rrup = c(12.4, 18.7, 25.3, 41.6, 63.2),
  mag  = c(5.8, 5.8, 6.1, 6.4, 6.4),
  vs   = c(760, 540, 420, 300, 250)
)

example_data$PGA <- model_4_geo(
  mmi  = example_data$mmi,
  rrup = example_data$rrup,
  mag  = example_data$mag,
  vs   = example_data$vs
)

example_data$PGA
```

### Example 2: Apply the model to an existing DYFI dataset

Assume the dataset is stored in a data frame named `dat` and contains the variables `CDI`, `rrup`, `magnitude`, and `Vs30`.

The corresponding Geocoded-1km based model can be applied:

```r
dat$PGA_geo <- model_4_geo(
  mmi  = dat$CDI,
  rrup = dat$rrup,
  mag  = dat$magnitude,
  vs   = dat$Vs30
)

dat$PGA_geo
```

The corresponding ZIP-code-based model can be applied in the same way:

```r
dat$PGA_zip <- model_4_zip(
  mmi  = dat$CDI,
  rrup = dat$rrup,
  mag  = dat$magnitude,
  vs   = dat$Vs30
)

dat$PGA_zip
```

The model functions return the PGA, in unit g.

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
