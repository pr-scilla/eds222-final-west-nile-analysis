library(tidyverse)

# Read data -----------------------------------------------------------------------------------------------------

# Read in monthly weather data for 1999 to 2025
temperature <- read_csv('~/eds222/final_proj_data/weather/contiguous_US_avg_monthly_temp_data_1999_2025.csv')

precip <- read_csv('~/eds222/final_proj_data/weather/contiguous_US_avg_monthly_precipiation_data_1999_2025.csv')

# Read in West Nile virus reported illness onset data for 1999 to 2025
wv1999 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_1999.csv')

wv2000 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2000.csv')

wv2001 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2001.csv')

wv2002 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2002.csv')

wv2003 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2003.csv')

wv2004 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2004.csv')

wv2005 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2005.csv')

wv2006 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2006.csv')

wv2007 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2007.csv')

wv2008 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2008.csv')

wv2009 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2009.csv')

wv2010 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2010.csv')

wv2011 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2011.csv')

wv2012 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2012.csv')

wv2013 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2013.csv')

wv2014 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2014.csv')

wv2015 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2015.csv')

wv2016 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2016.csv')

wv2017 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2017.csv')

wv2018 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2018.csv')

wv2019 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2019.csv')

wv2020 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2020.csv')

wv2021 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2021.csv')

wv2022 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2022.csv')

wv2023 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2023.csv')

wv2024 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2024.csv')

wv2025 <- read_csv('~/eds222/final_proj_data/westnile/wnv_hum_historic_Year and Month_2025.csv')

# Combine all West Nile virus dataframes into one dataframe
westnile <- rbind(wv1999, wv2000, wv2001, wv2002, wv2003, wv2004, wv2005, wv2006, wv2007, wv2008, wv2009, wv2010, wv2011, wv2012, wv2013, wv2014, wv2015, wv2016, wv2017, wv2018, wv2019, wv2020, wv2021, wv2022, wv2023, wv2024, wv2025)

# Update data types ---------------------------------------------------------------------------------------------

# Change Year and Reported Cases columns from double to integer
westnile$Year <- as.integer(westnile$Year)

westnile$`Reported Cases` <- as.integer(westnile$`Reported Cases`)

# Refactor Month column
westnile$Month <- factor(westnile$Month, levels = month.abb)

# Keep only relevant columns ------------------------------------------------------------------------------------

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

# Join data into one dataframe ----------------------------------------------------------------------------------

# Join westnile and temperture data
westnile <- westnile |> 
    inner_join(temp_f, join_by(Year, Month))

# Join precipitation data to westnile and temperature data
westnile <- westnile |> 
    inner_join(precip_in, join_by(Year, Month))

# Write .csv for westnile dataframe -----------------------------------------------------------------------------

write_csv(westnile, "output/westnile.csv")