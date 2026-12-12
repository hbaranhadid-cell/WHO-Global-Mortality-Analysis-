# Gender Disparities in Global Mortality Analysis (2016)

This repository contains an academic data visualisation project analysing gender disparities in global mortality based on official data from the **World Health Organisation (WHO)**.

The analysis and visualisations are implemented using **R** and formatted strictly according to the design and publication guidelines of **The Lancet** journal.

## Data Visualisation
The final plot utilises the official Lancet colour palette (`scale_fill_lancet`) and features standardised publication-grade text wrapping and axis number formatting:

![Global Gender Disparities in Mortality](global_gender_disparities_v2.png)

## Tools & Packages Used
- **R Programming Language**
- `tidyverse` (for data cleaning and reshaping)
- `ggplot2` (for high-quality data visualisation)
- `ggsci` (for official journal colour palettes)
- `scales` (for professional axis number formatting)

## Scientific Interpretation & Epidemiological Analysis

The generated visualisation reveals profound gender disparities in global mortality across the three macro-categories defined by the World Health Organisation (WHO) for the year 2016. The epidemiological insights from this data are detailed below:

### 1. Noncommunicable Diseases (NCDs)
- **Observation:** NCDs (such as cardiovascular diseases, cancers, and chronic respiratory conditions) constitute the absolute leading cause of global mortality for both sexes. However, male deaths significantly surpass female deaths by several million.
- **Epidemiological Context:** This stark contrast aligns with global health literature. Historically, males experience higher age-standardised mortality rates from NCDs, driven by a higher prevalence of behavioural risk factors in 2016, including tobacco use, alcohol consumption, and occupational stress.

### 2. Communicable, Maternal, Perinatal, and Nutritional Conditions
- **Observation:** While mortality from infectious and communicable diseases is lower than NCDs globally, a noticeable gender gap persists, with higher absolute deaths recorded in males.
- **Epidemiological Context:** This finding highlights biological and socioeconomic disparities in infectious disease vulnerability and healthcare-seeking behaviour, where males often face delayed diagnoses or higher biological susceptibility to certain pathogens.

### 3. Injuries
- **Observation:** The relative difference between sexes is most pronounced in the Injuries category. Male mortality eclipses female mortality by a massive margin.
- **Epidemiological Context:** This is a classic epidemiological pattern observed worldwide. Males are disproportionately exposed to external causes of death due to occupational hazards (heavy industries, construction), higher rates of road traffic accidents, and risk-taking behaviours.

### Conclusion for Health Policy
This analysis demonstrates that global mortality in 2016 was not gender-neutral. Understanding these structural disparities is critical for developing gender-responsive public health interventions and allocating healthcare resources effectively to mitigate preventable premature deaths.

### Top 10 Specific Causes of Death (Gender Disparities)

![Top 10 Specific Causes](top10_specific_cause_dumbbell.png)

* **Leading Global Killers:** Ischaemic heart disease and stroke account for the highest number of deaths worldwide, with males experiencing a noticeably higher mortality burden in both categories.
* **Reversed Gender Gap in Dementia:** Alzheimer disease and other dementias stand out as a major exception, where female mortality significantly exceeds male mortality (largely due to higher female life expectancy).
* **High Male Vulnerability:** External and lifestyle-related causes such as road injuries, lung cancers, and liver cirrhosis show wide gender gaps, disproportionately affecting men.

### 3. Age Distribution Across Top 5 Global Causes of Death (2016)
![Age Distribution Across Top 5 Causes](top5_causes_age_distribution.png)

* **Age-Specific Mortality Shift:** Non-communicable diseases such as Alzheimer disease, ischaemic heart disease, and stroke overwhelmingly affect older populations (aged 70+ and 60–69 years).
* **Early-Life Vulnerability:** Lower respiratory infections exhibit a starkly different epidemiological profile, with a substantial proportion of deaths occurring among infants (0–28 days) and children under five (1–59 months).
* **Policy Implication:** Effective public health interventions require age-targeted strategies prioritising maternal/child healthcare and vaccination for infectious respiratory diseases, alongside chronic disease management for ageing populations.

