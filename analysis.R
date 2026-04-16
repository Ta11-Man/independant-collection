# Load necessary libraries
library(dplyr)
library(ggplot2)
install.packages("lubridate") # Run this if you don't have lubridate installed
library(lubridate)

setwd("C:\\Users\\gabeh\\OneDrive\\Documents\\Purdue\\spring-2026\\agr333\\challenge\\independant-collection")

# 1. Load the data (Added fileEncoding to handle hidden characters)
products <- read.csv("products.csv", stringsAsFactors = FALSE, fileEncoding = "UTF-8-BOM")
reviews <- read.csv("reviews.csv", stringsAsFactors = FALSE, fileEncoding = "UTF-8-BOM")

# 2. Merge the datasets using the common 'key' column
products$key <- trimws(tolower(products$key))
reviews$key  <- trimws(tolower(reviews$key))

# This tells R that 'key' AND 'brand' are the same in both files
merged_ice_cream <- inner_join(reviews, products, by = c("key", "brand"))

# Convert the date column to a Date format
merged_ice_cream$date <- as.Date(merged_ice_cream$date)

# 3. Resulting Dataset Summary 
total_reviews <- nrow(merged_ice_cream)
unique_products <- length(unique(merged_ice_cream$name))
unique_brands <- unique(merged_ice_cream$brand)
date_range <- range(merged_ice_cream$date, na.rm = TRUE)

print(paste("Total Reviews:", total_reviews))
print(paste("Unique Ice Creams:", unique_products))
print(paste("Brands:", paste(unique_brands, collapse = ", ")))
print(paste("Date Range:", date_range[1], "to", date_range[2]))

# ==========================================
# 4. Visualizations
# ==========================================

# Plot 1: Histogram of Star Ratings
ggplot(merged_ice_cream, aes(x = stars)) +
  geom_histogram(binwidth = 1, fill = "skyblue", color = "black", alpha = 0.8) +
  labs(title = "Distribution of Ice Cream Review Ratings",
       x = "Star Rating (1 to 5)",
       y = "Number of Reviews") +
  theme_minimal()

# Plot 2: Average Rating by Brand
# First, calculate the average
brand_ratings <- merged_ice_cream %>%
  group_by(across(contains("brand"))) %>%  # This finds 'brand', 'brand.x', or 'brand.y'
  summarize(avg_rating = mean(stars, na.rm = TRUE)) %>%
  rename(brand = 1)

# Now plot it
ggplot(brand_ratings, aes(x = reorder(brand, -avg_rating), y = avg_rating, fill = brand)) +
  geom_bar(stat = "identity", color = "black") +
  labs(title = "Average Review Rating by Ice Cream Brand",
       x = "Brand",
       y = "Average Star Rating") +
  theme_minimal() +
  theme(legend.position = "none")

# Plot 3: Volume of Reviews Over Time
# Group dates by month/year to make the chart cleaner
merged_ice_cream$year_month <- floor_date(merged_ice_cream$date, "month")

reviews_over_time <- merged_ice_cream %>%
  group_by(year_month) %>%
  summarize(review_count = n())

ggplot(reviews_over_time, aes(x = year_month, y = review_count)) +
  geom_line(color = "darkred", size = 1) +
  labs(title = "Volume of Ice Cream Reviews Over Time",
       x = "Date",
       y = "Number of Reviews") +
  theme_minimal()
