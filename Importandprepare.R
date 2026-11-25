data <- read.csv("r_practical_sample_with_errors.csv")

# Remove duplicate records
data <- data[!duplicated(data), ]

# Standardize gender
data$gender[data$gender == "female"] <- "Female"
data$gender[data$gender == "F"] <- "Female"

# Correct invalid values
data$age[data$age < 0 | data$age > 100] <- NA
data$hospital_days[data$hospital_days < 0] <- NA
data$treatment_cost[data$treatment_cost < 0] <- NA

# Convert categorical columns
data$gender <- factor(data$gender)
data$district <- factor(data$district)
data$readmitted <- factor(data$readmitted,
                          levels = c("No", "Yes"))

# Check dataset
str(data)
summary(data)
