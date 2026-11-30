# West Nile Case Trends In the Contiguous United States

### EDS 222 Final Project

This repository houses data, code, and figures used for an analysis exploring weather-driven patterns of reported West Nile Virus human disease cases in the contiguous United States using negative binomial regression. The final deliverable of this analysis is a technical blog post published to my personal website.

Blog post: [Case by Case](https://pr-scilla.github.io/eds222-final-west-nile-analysis/reports/blog-post.html)

## Repository Structure:

 ```{r}
    .
    ├── README.md
    ├── 1_clean_data.R      # cleaned and joined data, saves to output/
    ├── _quarto.yml         # renders blog post into docs/
    ├── docs/           
    |   └── figs/           # images used in rendered blog post 
    |   └── reports/        # rendered blog post 
    ├── figs/               # images used in blog-post.qmd  
    ├── output/             # cleaned westnile data
    └── reports/
    |   └── blog-post.qmd   # editable blog post
    └── .gitignore
        └── data/           # data folder containing raw data
            └── weather/    # NOAA temp and precipitation data
            └── westnile/   # CDC West Nile case data
```

## Data Access

To avoid pushing large data files to GitHub, the `data` folder in this repository was added to `.gitignore`. 

For reproducibility in the event that the source data files are no longer accessible, cleaned and joined data are saved in this repository as `westnile.csv` in the `output/` folder. 

To replicate the analysis using original source data, a `data/` folder containing `weather/` and `westnile/` folders would be added at the root of the repository. Save the following raw data files:
    
    In `weather/`:

    Download and save contiguous_US_avg_monthly_precipitation_data_1999_2025.csv (select Precipitation as Parameter) and contiguous_US_avg_monthly_temp_data_1999_2025.csv (select Average Temperature as Parameter) from [NOAA National Centers for Environmental Information, 2026](#data-sources). 

    In `westnile/`:

    Download and save each wnv_hum_historic_Year and Month_YYYY.csv file for every year from 1999 to 2025 from [Centers for Disease Control and Prevention, 2026](#data-sources). Follow these steps for each year:
    - Navigate to Explore human data for 1999-2025
    - In the Year dropdown, select a year
    - In the Type of case dropdown, select All disease cases
    - Under West Nile virus human disease cases reported by month of illness onset, 1999, All disease cases, click Download Data (CSV) link
    - Repeat for each year (1999 through 2025)

## Data Sources

Centers for Disease Control and Prevention. (2026, September 16). Historic data (1999–2025): West Nile virus human disease cases reported by month of illness onset, all disease cases \[Dataset/Dashboard\]. U.S. Department of Health and Human Services. Retrieved November 2026 from https://www.cdc.gov/west-nile-virus/data-maps/historic-data.html

NOAA National Centers for Environmental Information. (2026, November). Climate at a Glance: National time series \[Dataset\]. Retrieved November 2026 from https://www.ncei.noaa.gov/access/monitoring/climate-at-a-glance/national/time-series/110/tavg/1/8/1999-2025?base_prd=true&begbaseyear=1999&endbaseyear=2025

## Contributors 

Author: [Priscilla Pierce](https://github.com/pr-scilla)

## References

[EDS 222: Statistics for Environmental Data Science](https://eds-222-stats-f26.github.io/) Instructor: Max Czapanskiy, Teaching Assistant: Sloane Stephenson

The following sources were used for background context in this analysis:

Centers for Disease Control and Prevention. (2026, June 16). About West Nile. U.S. Department of Health and Human Services. https://www.cdc.gov/west-nile-virus/about/index.html

Van Beusekom, M. (2026, July 2). US sees earliest start to West Nile virus season and most cases by late June since 2004. Center for Infectious Disease Research and Policy (CIDRAP). https://www.cidrap.umn.edu/west-nile/us-sees-earliest-start-west-nile-virus-season-and-most-cases-late-june-2004