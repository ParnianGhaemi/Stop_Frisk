data=stop_frisks

# 2. Check the structure of the data to see variable types and missing values
str(data)  

# Check for missing values in each column
sum(is.na(data$year))    # should be 0 if no missing values in 'year'
sum(is.na(data$stops))   # should show 2 if you have 2 missing values

# Option 2: Replace missing values with a number (e.g., 0 or the column mean)
data$stops[is.na(data$stops)] <- 0  # replace with 0

#Check the class of each variable to make sure they are numeric
class(data$year)   # should return "integer"
class(data$stops)  # should return "integer"

#Verify missing values in each column
sum(is.na(data$Variable1))  
sum(is.na(data$Variable2)) 

# Load ggplot2 package
library(ggplot2)

# Bar chart of stops per year
library(scales)  # for the comma() function

library(scales)  # for the comma() function

ggplot(data, aes(x = factor(year), y = stops)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Documented Stop and Frisks 1990-2024", x = "Year", y = "Number of Stops") +
  theme_minimal(base_family = "Times New Roman") +  # set all text to Times New Roman +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),      # rotate x-axis labels
    panel.grid.major.y = element_line(color = "gray70"),    # strong horizontal major lines
    panel.grid.minor.y = element_line(color = "gray80"),    # lighter horizontal minor lines
    panel.grid.major.x = element_blank(),                   # remove vertical grid lines
    panel.grid.minor.x = element_blank()                    # remove vertical minor lines
  ) + 
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  scale_y_continuous(
    breaks = seq(0, max(data$stops, na.rm = TRUE), 100000),
    labels = scales::comma  # shows 0, 100,000, 200,000 instead of 0, 1e+05, etc.
  )



