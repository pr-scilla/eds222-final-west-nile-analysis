# Load packages
library(MASS) 
library(tidyverse)
library(performance) 
library(gt)


# Read in monthly weather data for 1999 to 2025
temperature <- read_csv('data/weather/contiguous_US_avg_monthly_temp_data_1999_2025.csv')

precip <- read_csv('data/weather/contiguous_US_avg_monthly_precipiation_data_1999_2025.csv')

# Read in West Nile virus reported illness onset data for 1999 to 2025
wv1999 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_1999.csv')

wv2000 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2000.csv')

wv2001 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2001.csv')

wv2002 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2002.csv')

wv2003 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2003.csv')

wv2004 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2004.csv')

wv2005 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2005.csv')

wv2006 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2006.csv')

wv2007 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2007.csv')

wv2008 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2008.csv')

wv2009 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2009.csv')

wv2010 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2010.csv')

wv2011 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2011.csv')

wv2012 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2012.csv')

wv2013 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2013.csv')

wv2014 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2014.csv')

wv2015 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2015.csv')

wv2016 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2016.csv')

wv2017 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2017.csv')

wv2018 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2018.csv')

wv2019 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2019.csv')

wv2020 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2020.csv')

wv2021 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2021.csv')

wv2022 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2022.csv')

wv2023 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2023.csv')

wv2024 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2024.csv')

wv2025 <- read_csv('data/westnile/wnv_hum_historic_Year and Month_2025.csv')

# Combine all West Nile virus dataframes into one dataframe
westnile <- rbind(wv1999, wv2000, wv2001, wv2002, wv2003, wv2004, wv2005, wv2006, wv2007, wv2008, wv2009, wv2010, wv2011, wv2012, wv2013, wv2014, wv2015, wv2016, wv2017, wv2018, wv2019, wv2020, wv2021, wv2022, wv2023, wv2024, wv2025)

# Update data types ---------------------------------------------------

# Change Year and Reported Cases columns from double to integer
westnile$Year <- as.integer(westnile$Year)

westnile$`Reported Cases` <- as.integer(westnile$`Reported Cases`)

# Refactor Month column
westnile$Month <- factor(westnile$Month, levels = month.abb)

# Keep only relevant columns ------------------------------------------

# Drop Type column
westnile <- select(westnile, -Type)

# Create Year and Month columns for temperature using Date column
temp_f <- temperature |>
  mutate(Year = as.integer(str_sub(Date, 1, 4))) |> # Pull out year and convert to integer 
  mutate(Month = as.integer(str_sub(Date, 5, 6))) |> # Pull out month and convert to integer 
  mutate(Month = month.abb[Month]) |> # Convert month number to abbreviated month name
  mutate(Month = factor(Month, levels = month.abb)) |> # Refactor month
  mutate(avg_temp_f = Value) # Rename Value column to avg_temp_f

# Drop Date, Value, and Departure from Average columns
temp_f <- select(temp_f, c(-Date, -Value, -`Departure from Average`))

# Create Year and Month columns for precipitation using Date column
precip_in <- precip |>
  mutate(Year = as.integer(str_sub(Date, 1, 4))) |> # Pull out year and convert to integer 
  mutate(Month = as.integer(str_sub(Date, 5, 6))) |> # Pull out month and convert to integer 
  mutate(Month = month.abb[Month]) |> # Convert month number to abbreviated month name
  mutate(Month = factor(Month, levels = month.abb)) |> # Refactor month
  mutate(avg_precip_in = Value) # Rename Value column to avg_precip_in

# Drop Date, Value, Departure from Average, and Percent of Average columns
precip_in <- select(precip_in, c(-Date, -Value, -`Departure from Average`, -`Percent of Average`))

# Join data into one dataframe -----------------------------------------

# Join westnile and temperture data
westnile <- westnile |> 
    inner_join(temp_f, join_by(Year, Month))

# Join precipitation data to westnile and temperature data
westnile <- westnile |> 
    inner_join(precip_in, join_by(Year, Month))

# Write .csv for westnile dataframe --------------------------------------

write_csv(westnile, "output/westnile.csv")



# Determine average of number of cases by month for the entire year range
avg_cases_by_month <- westnile |> 
    summarize(avg_cases_count = mean(`Reported Cases`), .by = Month)

avg_cases_by_month$Month <- as_factor(avg_cases_by_month$Month)

ggplot(avg_cases_by_month, aes(x = Month, y = avg_cases_count)) +
    geom_col() +
    labs(
        title = "Average Number of West Nile Cases Reported by Month,\n 1999 - 2025",
        x = "Month",
        y = "Average Number of Cases"
    ) 



# Determine average temperature by month for the entire year range
avg_temp_by_month <- westnile |> 
    summarize(avg_month_temp_f = mean(avg_temp_f), .by = Month)

# Join average number of cases by month and average temperature by month 
resp_and_exp_avg <- avg_cases_by_month |> 
    inner_join(avg_temp_by_month, join_by(Month))

resp_and_exp_avg$Month <- as_factor(resp_and_exp_avg$Month)

# Set coefficient to transform data

coef <- 14 # largest avg cases value is approximately 14 times larger than largest temperature value

ggplot(resp_and_exp_avg, aes(x = Month, group = 1)) +
  geom_line(aes(y = avg_month_temp_f), color = "red") + 
  geom_col(aes(y= avg_cases_count / coef)) +
  scale_y_continuous(
    # First axis title
    name = "Average Temperature (F°)",
    # Add a second axis and specify its features
    sec.axis = sec_axis(~.*coef, name="Average Number of Cases")) +
    labs(
        title = "Average Temperature and Number of West Nile Cases\n Reported by Month, 1999 - 2025"
    )


# Lag temperature and precipitation by one month to account for time for mosquito development

westnile_lag <- westnile |> 
    mutate(prev_month_avg_temp_f = lag(avg_temp_f, n=1)) |>
    mutate(prev_month_avg_precip_in = lag(avg_precip_in, n=1)) 

# Assign meteorological (NOAA) seasons to months to use in models ----------
# https://www.noaa.gov/education/multimedia/infographic/infographic-meteorological-and-astronomical-seasons

westnile_lag <- westnile_lag |> 
  mutate(season = case_when(
    Month %in% c("Sep", "Oct", "Nov") ~ "Fall",
    Month %in% c("Dec", "Jan", "Feb") ~ "Winter",
    Month %in% c("Mar", "Apr", "May") ~ "Spring",
    Month %in% c("Jun", "Jul", "Aug") ~ "Summer"))

# Change year to factor --------------------------------------------------

westnile_lag$Year <- as.factor(westnile_lag$Year)


# Mean centered temp and precip ------------------------------------------

westnile_lag$centered_prev_mnth_avg_temp_f <- westnile_lag$prev_month_avg_temp_f - mean(westnile_lag$prev_month_avg_temp_f, na.rm = TRUE)

westnile_lag$centered_prev_mnth_avg_precip_in <-westnile_lag$prev_month_avg_precip_in - mean(westnile_lag$prev_month_avg_precip_in, na.rm = TRUE)

# Check for overdispersion --------------------------------------------------

# Fit westnile data to poisson regression model
westnile_poisson <- glm(`Reported Cases` ~ centered_prev_mnth_avg_temp_f + centered_prev_mnth_avg_precip_in, family = poisson(link = 'log'), data = westnile_lag)

westnile_poisson_2 <- glm(`Reported Cases` ~ centered_prev_mnth_avg_temp_f + centered_prev_mnth_avg_precip_in + Month + Year, family = poisson(link = 'log'), data = westnile_lag)


# Check for overdispersion (both of above exhibit overdispersion)
performance::check_overdispersion(westnile_poisson)

# Compare additive and interactive ------------------------------------------

# Additive negative binomial regression model
westnile_nb_glm_add <- MASS::glm.nb(`Reported Cases` ~ centered_prev_mnth_avg_temp_f + centered_prev_mnth_avg_precip_in, data = westnile_lag)

westnile_nb_glm_add2 <- MASS::glm.nb(`Reported Cases` ~ centered_prev_mnth_avg_temp_f + centered_prev_mnth_avg_precip_in + Month, data = westnile_lag)

# Interactive negative binomial regression model
westnile_nb_glm_int <- MASS::glm.nb(`Reported Cases` ~ centered_prev_mnth_avg_temp_f * centered_prev_mnth_avg_precip_in, data = westnile_lag)

westnile_nb_glm_int2 <- MASS::glm.nb(`Reported Cases` ~ centered_prev_mnth_avg_temp_f * centered_prev_mnth_avg_precip_in + Month, data = westnile_lag)

# Compare additive and interactive
compare_models <- anova(westnile_nb_glm_add, westnile_nb_glm_int)

# Extract p-value
p_val <- compare_models$`Pr(Chi)`[2]

print(paste("The ANOVA p-value is: ", p_val))

# Compare interactive to interactive with month and year -------------------

westnile_nb_glm_int_month_yr <- MASS::glm.nb(`Reported Cases` ~ centered_prev_mnth_avg_temp_f * centered_prev_mnth_avg_precip_in + Month + Year, data = westnile_lag)

compare_month_yr <- anova(westnile_nb_glm_int, westnile_nb_glm_int_month_yr)

# Extract p-value
p_val <- compare_month_yr$`Pr(Chi)`[2]

print(paste("The ANOVA p-value is: ", p_val)) # Keep month and year

# Interactive model summary
summary(westnile_nb_glm_int_month_yr)

# 95% confidence intervals
confint(westnile_nb_glm_int_month_yr)

# Coefficients exponentiated table

coef_exp <- exp(coef(westnile_nb_glm_int_month_yr))
ci_lower_bound_exp <- exp(confint(westnile_nb_glm_int_month_yr)[, "2.5 %"])
ci_upper_bound_exp <- exp(confint(westnile_nb_glm_int_month_yr)[, "97.5 %"])

coef_table <- tibble(
  Coefficients = c(
    "(Intercept)",
    "Previous Month's Avg Temp (F)",
    "Previous Month's Avg Precip (in)",
    "Previous Month's Avg Temp (F) * Precip (in)",
    "Month: Feb", "Month: Mar", "Month: Apr", "Month: May", "Month: Jun",
    "Month: Jul", "Month: Aug", "Month: Sep", "Month: Oct", "Month: Nov", "Month: Dec",
    paste0("Year: ", 2000:2025)
  ),
  Exponentiated = c(
    coef_exp[1:3],
    coef_exp[41],
    coef_exp[4:40]
  ),
  `95% Confidence Interval, Lower Bound` = c(
    ci_lower_bound_exp[1:3],
    ci_lower_bound_exp[41],
    ci_lower_bound_exp[4:40]
  ),
  `95% Confidence Interval, Upper Bound` = c(
    ci_upper_bound_exp[1:3],
    ci_upper_bound_exp[41],
    ci_upper_bound_exp[4:40]
  )
)

coef_table |> 
   gt() |> 
  fmt_number(
    columns = where(is.numeric),
    decimals = 2
  )


# Plot interaction, similar to existing plot. Note lack of significance for precipitation
# Include a curve showing relationship only, no precipitation. 


# Prediction grid for westnile interactive negative binomial model temp and precip relationship
predict_cases <- expand.grid(
  centered_prev_mnth_avg_temp_f = seq(
    min(westnile_lag$centered_prev_mnth_avg_temp_f, na.rm = TRUE),
    max(westnile_lag$centered_prev_mnth_avg_temp_f, na.rm = TRUE),
    length.out = 101
  ),
  centered_prev_mnth_avg_precip_in = seq(
    min(westnile_lag$centered_prev_mnth_avg_precip_in, na.rm = TRUE),
    max(westnile_lag$centered_prev_mnth_avg_precip_in, na.rm = TRUE),
    length.out = 101
  ),
  Month = as.factor("Aug"), # Set month to typical peak case month
  Year = as.factor(2012) # Set year to year in the middle of year range
)

# Predict estimated count of reported cases
predict_cases$estimated_count <- predict(
  westnile_nb_glm_int_month_yr,
  newdata = predict_cases,
  type = "response"
)

# Organize results into bins of high, moderate, and low precipitation
predict_cases <- predict_cases |> 
    mutate(precip_bin = case_when(
    centered_prev_mnth_avg_precip_in >= min(centered_prev_mnth_avg_precip_in) & centered_prev_mnth_avg_precip_in < -0.16 ~ "Lower than Average (0.96 to 2.4 in)",
    centered_prev_mnth_avg_precip_in >= -0.16 & centered_prev_mnth_avg_precip_in < 0.04 ~ "Average (~ 2.5 in)",
    centered_prev_mnth_avg_precip_in >= 0.04 & centered_prev_mnth_avg_precip_in <= max(centered_prev_mnth_avg_precip_in) ~ "Higher than Average (2.6 to 4.46 in)"
  ))

# Group data for plotting 
plot_predictions <- predict_cases |> 
    group_by(centered_prev_mnth_avg_temp_f, precip_bin) |>
    summarise(estimated_count = mean(estimated_count), .groups = "drop") |> 
    mutate(`Previous Month Precipitation` = factor(precip_bin, levels = c("Lower than Average (0.96 to 2.4 in)", "Average (~ 2.5 in)", "Higher than Average (2.6 to 4.46 in)")))


# Plot predictions
ggplot(plot_predictions, aes(x = centered_prev_mnth_avg_temp_f, y = estimated_count)) +
    geom_point(aes(x = centered_prev_mnth_avg_temp_f, y = `Reported Cases`), data = westnile_lag, na.rm = TRUE) +
    geom_line(aes(color = `Previous Month Precipitation`)) + 
  scale_x_continuous(breaks = c(-20, -10, 0, 10, 20), labels = c(33.7, 43.7, 53.7, 63.7, 73.7)) +
    labs(title = 'Relationship Between Temperature, Precipitation, and West Nile Virus Cases', 
      x = 'Previous Month Average Temperature, °F', 
      y = 'Reported West Nile Cases')







# Plot Seasonality: Expected cases across all 12 months for select years, arrange plots together

# Plot Annual Trend: Expected (month) cases from 1999 to 2025. Do for every month and arrange plots together by season (winter, spring, summer, fall)