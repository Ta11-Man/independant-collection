# Project Report - AGR 333

By Gabriel Halstead :)

### Motivation

I chose to analyze consumer reviews of ice cream because I thought it would be a fun lighthearted thing to review with interesting insights that we might not think about all the time. Ice cream is a universally beloved treat, and I wanted to see if there were clear differences in how people rate various premium and standard brands, and whether consumers tend to leave positive or negative feedback when reviewing food products online.

### Data Collection

I sourced a public, real-world dataset from Kaggle consisting of ice cream products and consumer reviews (found [here](https://www.kaggle.com/datasets/tysonpo/ice-cream-dataset?resource=download)). The data was provided in separate CSV files (`products.csv` and `reviews.csv`), which included product descriptions, brand names, star ratings, and review dates. I used R and the `dplyr` package to clean the data and perform an inner_join on a shared "key" column to merge the product details with the individual reviews. It required me to also join on the “brand” to get the most accurate results.

### Resulting Dataset

The final merged dataset contains a massive 21,674 total reviews across 240 unique ice cream products. The data covers four major ice cream brands: Ben & Jerry's (bj), Häagen-Dazs (hd), Talenti (talenti), and Breyers (breyers). The date range for the analyzed reviews spans from 1/1/2018 to 9/9/2020.

### Visualizations and Analysis

1. **Distribution of Ice Cream Review Ratings** (rating-distro.png): I created a histogram using ggplot2 to analyze the frequency of different star ratings. The chart reveals a heavily left-skewed distribution, showing that the vast majority of reviews (over 15,000) are 5-star ratings. There is a secondary, much smaller peak at 1-star ratings, indicating that consumers are highly polarized but overwhelmingly positive.
   <img src="rating-distro.png">

2. **Average Review Rating by Ice Cream Brand** (review-by-brand.png): I grouped the data by brand and calculated the mean star rating, visualizing the result in a bar chart. The chart shows that Talenti holds the highest average rating, closely followed by Ben & Jerry's and Häagen-Dazs. Breyers has the lowest average rating of the four, though all brands impressively maintain an average above 4.0 stars.
   <img src="review-by-brand.png">

3. **Volume of Ice Cream Reviews Over Time** (ice-vol.png): I used a line graph to track how frequently reviews were posted over time. The visualization shows distinct peaks and valleys, with massive spikes in review volume occurring around mid-2018 and an even larger, sharper spike in early-to-mid 2020.
   <img src="ice-vol.png">

### Key Insights

- **Extreme Consumer Polarization**: The histogram proves that consumers rarely leave moderate (2, 3, or 4-star) reviews for ice cream. They are highly motivated to review a product only when they absolutely love it (5 stars) or when they strongly dislike it (1 star).
- **High Industry Standards**: Despite the fierce competition among these four distinct brands, customer satisfaction is remarkably high across the board. Every brand averaging over 4.0 stars suggests that consumers are generally very happy with their ice cream purchases, regardless of whether they buy premium gelato (Talenti) or a more standard grocery brand (Breyers).
- **Event-Driven Review Spikes**: The massive surge in review volume in mid-2020 suggests that external factors strongly influence consumer behavior. This spike likely correlates with the onset of the 2020 pandemic, where consumers were spending more time at home, buying comfort foods like ice cream, and interacting more frequently with online review platforms.

### Reflection

Through this project, I learned how to handle and merge real-world relational datasets using R. I discovered how to troubleshoot data cleaning issues, such as dealing with hidden characters (BOM) when importing CSVs, and how to properly format dates for time-series analysis. Building the visualizations taught me how to effectively use `ggplot2` to uncover stories hidden in raw data.

---

**Thank You!**
Thank you for letting me participate in the challenge! I had a great time in Purdue's AGR 333 course.

---
