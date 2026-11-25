# Set working directory
setwd("C:/Pfiles2026-7/Btech Class/ML/xyx")

# Import dataset
data <- read.csv("r_practical_sample_with_errors.csv")

# Display dataset
View(data)

# Display first six rows
head(data)

# Display last six rows
tail(data)


# Display dataset structure
str(data)

# Display number of rows and columns
dim(data)

# Display column names
names(data)

# Display number of rows
nrow(data)

# Display number of columns
ncol(data)

# Display summary statistics
summary(data)

# Display first six records
head(data)


# Count missing values in each column
colSums(is.na(data))

# Count all missing values
sum(is.na(data))

# Display rows containing missing values
data[!complete.cases(data), ]

# Calculate percentage of missing values
colMeans(is.na(data)) * 100


# Count duplicate rows
sum(duplicated(data))

# Display duplicate rows
data[duplicated(data), ]

# Remove duplicate records
data <- data[!duplicated(data), ]

# Check again
sum(duplicated(data))

# Find ages below 0 or above 100
data[data$age < 0 | data$age > 100, ]

# Check negative hospital days
data[data$hospital_days < 0, ]
data[data$treatment_cost < 0, ]


# Display unique gender values
unique(data$gender)

# Count gender categories
table(data$gender)



# STEP 1: Remove duplicate records
data <- data[!duplicated(data), ]

# STEP 2: Standardize gender
data$gender[data$gender == "female"] <- "Female"
data$gender[data$gender == "F"] <- "Female"

# STEP 3: Correct impossible ages
data$age[data$age < 0 | data$age > 100] <- NA

# STEP 4: Correct negative hospital days
data$hospital_days[data$hospital_days < 0] <- NA

# STEP 5: Correct negative treatment costs
data$treatment_cost[data$treatment_cost < 0] <- NA

# STEP 6: Replace missing ages with median
data$age[is.na(data$age)] <-
  median(data$age, na.rm = TRUE)

# STEP 7: Replace missing hospital days with median
data$hospital_days[is.na(data$hospital_days)] <-
  median(data$hospital_days, na.rm = TRUE)

# STEP 8: Replace missing treatment costs with median
data$treatment_cost[is.na(data$treatment_cost)] <-
  median(data$treatment_cost, na.rm = TRUE)


# Calculate first quartile
Q1 <- quantile(data$treatment_cost, 0.25)

# Calculate third quartile
Q3 <- quantile(data$treatment_cost, 0.75)

# Calculate interquartile range
IQR_value <- IQR(data$treatment_cost)

# Calculate lower and upper limits
lower <- Q1 - 1.5 * IQR_value
upper <- Q3 + 1.5 * IQR_value

# Display outliers
data[data$treatment_cost < lower |
     data$treatment_cost > upper, ]

# Summary of all variables
summary(data)

# Mean age
mean(data$age)

# Median age
median(data$age)

# Standard deviation of age
sd(data$age)

# Minimum age
min(data$age)

# Maximum age
max(data$age)

# Mean treatment cost
mean(data$treatment_cost)

# Mean hospital days
mean(data$hospital_days)

