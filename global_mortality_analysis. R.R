# ==============================================================================
# PROJECT: Gender Disparities in Global Mortality (2016)
# AUTHOR: Baran
# DESCRIPTION: Visualizing WHO data using Lancet Journal design standards
# ==============================================================================

# 1. Load Required Libraries
library(tidyverse)
library(readxl)
library(ggsci)
library(scales)

# 2. Load and Clean Raw Data
data_2016 <- read_excel("GHE2016_Deaths_Global_2000_2016.xls", sheet = "2016 Global", skip = 9)

clean_data <- data_2016 |>
  select(1, 2, everything())

# 3. Data Preparation & Long-Format Reshaping
gender_data <- clean_data |>
  select(
    Disease = `...3`,
    Male = `...8`,
    Female = `...9`
  ) |>
  filter(Disease %in% c(
    "Communicable, maternal, perinatal and nutritional conditions",
    "Noncommunicable diseases",
    "Injuries"
  )) |>
  mutate(
    Male = as.numeric(Male),
    Female = as.numeric(Female),
    Disease = case_when(
      Disease == "Communicable, maternal, perinatal and nutritional conditions" ~ "Communicable & Nutritional",
      TRUE ~ Disease
    )
  ) |>
  pivot_longer(
    cols = c(Male, Female),
    names_to = "Gender",
    values_to = "Deaths"
  )

# 4. Generate Publication-Grade Visualization (Lancet Style)
ggplot(data = gender_data, aes(x = reorder(Disease, -Deaths), y = Deaths, fill = Gender)) +
  geom_col(position = "dodge", width = 0.7) +
  geom_text (aes (label = paste0 (round (Deaths / 1e6, 1), "M")), position = position_dodge (width = 0.7), vjust = -0.5, fontface = "bold") +
  theme_classic() +
  scale_fill_lancet() +
  scale_y_continuous ( 
    labels = scales::label_number(suffix = "M", scale = 1e-6),  
    expand = expansion(mult = c(0, 0.15))) +
  scale_x_discrete(labels = function(x) str_wrap(x, width = 20)) +
  theme(
    axis.text.x = element_text(color = "black", size = 9, face = "bold"),
    axis.text.y = element_text(color = "black", size = 9),
    axis.title = element_text(face = "bold", size = 10),
    plot.title = element_text(face = "bold", size = 14, hjust = 0),
    plot.subtitle = element_text(color = "gray30", size = 11),
    legend.position = "right",
    legend.title = element_text(face = "bold")
  ) +
  labs(
    title = "Gender Disparities in Global Mortality (2016)",
    subtitle = "Demographic Health Equity Analysis of WHO Global Health Estimates",
    x = "Cause of Death",
    y = "Number of Deaths",
    caption = "Source: World Health Organization (WHO) | Visualized by Baran"
  )

# 5. Save the Final High-Resolution Plot
ggsave("global_gender_disparities_v2.png", width = 10, height = 6, dpi = 300)

#=========================================================================
# part 2:  Top 10 specific causes  (Dumbbell Plot)
#=========================================================================
colnames (clean_data)
head (clean_data, 10) 
# filter_disease
specific_causes <- clean_data %>% filter (!is.na (...5), is.na (...6)) %>% select (
  cause = ...5, 
  Total = ...7, 
  Male = ...8, 
  Female = ...9,  
) %>% 
  arrange (desc (Total)) %>% 
  slice_head (n = 10) 
# basic structure of a dumbbell chart
p_dumbbell <- ggplot (specific_causes)+
  geom_segment (aes (x = Female,xend = Male, y = reorder (cause, Total), yend = reorder(cause, Total)), color = "gray70", linewidth = 1.5)+ 
  geom_point (aes (x = Female, y = reorder(cause, Total), color = "Female"), size = 4)+
  geom_point(aes(x = Male, y = reorder(cause, Total), color = "Male"), size = 4)
print (p_dumbbell) 
#char formatting & styling
p_dumbbell_final <- p_dumbbell + 
  scale_color_manual (
    name = "Gender", 
    values = c("Female" = "#1B365D", "Male" = "#D9381E")
  ) +
  scale_x_continuous(
    labels = scales:: label_number (scale = 1e-6, suffix = "M") 
  ) +
  labs (
    title = "Top 10 Specific Causes of Death by Gender (2016)", 
    subtitle = "Comparison of mortality rates between males and females", 
    x = "Number of Deaths",
    y = NULL, 
    caption = "Source: World Health Organization (WHO)"
  ) +
  theme_minimal (base_size = 11) +
theme ( 
  plot.title = element_text (face = "bold", size = 13), 
  legend.position = "top")
print(p_dumbbell_final) 
  #saving for GitHub
ggsave("top10_specific_cause_dumbbell.png", plot = p_dumbbell_final, width = 10, height = 6, dpi = 300, bg = "white")
#===================================
#part 3: mortality by age group
#===================================
library (tidyverse) 
age_data <- clean_data %>% 
  #filter_data
  filter (!is.na(...5), is.na(...6)) %>%
  mutate (
    `0-28 days` = ...10 + ...18,
    `1-59 months` = ...11 + ...19,
    `5-14 years` = ...12 + ...20,
    `15-29 years` = ...13 + ...21,
    `30-49 years` = ...14 + ...22,
    `50-59 years` = ...15 + ...23,
    `60-69 years` = ...16 + ...24,
    `70+ years` = ...17 + ...25
  ) %>%
  select (
    Cause = ...5,
    Total = ...7,
    `0-28 days`, `1-59 months`, `5-14 years`, `15-29 years`, 
    `30-49 years`, `50-59 years`, `60-69 years`, `70+ years`
  ) %>%
  arrange( desc (Total)) %>%
  slice_head (n = 5) 
print (age_data) 
#reshape the chart from wide to long
age_long <- age_data %>%
  pivot_longer (
    cols = `0-28 days` : `70+ years`,
    names_to = "Age_Group",
    values_to = "Deaths"
  )
head (age_long, 10) 
#locking the logical combination of age group
age_long <- age_long %>%
  mutate (
    Age_Group = factor (Age_Group, levels = c (
      "0-28 days", "1-59 months", "5-14 years", "15-29 years",
      "30-49 years", "50-59 years", "60-69 years", "70+ years"
  )))
#Stacked bar chart
p_age <- ggplot (age_long, aes (x = Deaths, y = reorder (Cause, Total), fill = Age_Group)) +
  geom_col (position = "fill")
print (p_age) 
# chart formatting & styling
p_age_final <- p_age +
  scale_fill_viridis_d (option = "plasma", direction = -1, name = "Age Group") +
  scale_x_continuous (labels = scales::percent) +
  labs (
    title = "Age Distribution Across Top 5 Global Cause of Death (2016)",
    subtitle = "percentage share of mortality by age group for leading specific causes",
    x = "Percentage of Total Deaths",
    y = NULL,
    caption = "Source: World Health Organization (WHO)"
  ) +
  theme_minimal (base_size = 11) +
  theme (
    plot.title = element_text (face = "bold", size = 13),
    legend.position = "right"
  )
print (p_age_final)
ggsave ("top5_causes_age_distribution.png", plot = p_age_final, width = 10, height = 6, dpi = 300, bg = "white")

 
