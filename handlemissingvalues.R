
# Identify numerical columns
numeric_cols <- c("age", "hospital_days", "treatment_cost")

# Calculate medians using training data
medians <- sapply(
  train_data[numeric_cols],
  median,
  na.rm = TRUE
)

# Replace missing values in training and testing
for (col in numeric_cols) {

  train_data[[col]][is.na(train_data[[col]])] <-
    medians[col]

  test_data[[col]][is.na(test_data[[col]])] <-
    medians[col]
}

# Check missing values
colSums(is.na(train_data))
colSums(is.na(test_data))

# Display cleaned datasets
summary(train_data)
summary(test_data)

#kgukgWTUH
dim(train_data)
dim(test_data)

table(train_data$readmitted)
table(test_data$readmitted)

colSums(is.na(train_data))
colSums(is.na(test_data))