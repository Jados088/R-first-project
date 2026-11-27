# Q1: Import the Bank dataset
bank_data <- read.csv("Bank_data.csv")

# Display the first six rows
head(bank_data)

# Display the last six rows
tail(bank_data)

# Display the dimensions of the dataset
dim(bank_data)

# Display the number of rows
nrow(bank_data)

# Display the number of columns
ncol(bank_data)

# Display the column names
names(bank_data)

# Display the structure of the dataset
str(bank_data)


# Q2(a): Remove the unnecessary X column
if ("X" %in% names(bank_data)) {
  bank_data$X <- NULL
}

# Check the remaining columns
names(bank_data)


# Q2(b): Convert the target variable into binary values

bank_data$y <- ifelse(
  tolower(as.character(bank_data$y)) == "yes",
  1,
  0
)

# Convert y into a factor
bank_data$y <- factor(
  bank_data$y,
  levels = c(0, 1)
)

# Check the target variable
table(bank_data$y)

# Check its data type
str(bank_data$y)




# Q2(c): Check missing values in each column
colSums(is.na(bank_data))

# Calculate total missing values
sum(is.na(bank_data))


# Remove rows containing missing values, if necessary
bank_data <- na.omit(bank_data)

# Confirm that missing values have been removed
sum(is.na(bank_data))





# Q3: Set random seed for reproducibility
set.seed(0)

# Split the data into 80% training and 20% testing
split <- sample.split(
  bank_data$y,
  SplitRatio = 0.80
)

# Create training dataset
train_data <- subset(
  bank_data,
  split == TRUE
)

# Create testing dataset
test_data <- subset(
  bank_data,
  split == FALSE
)

# Display training dataset dimensions
dim(train_data)

# Display testing dataset dimensions
dim(test_data)

# Display the number of observations in each dataset
cat("Training rows:", nrow(train_data), "\n")
cat("Testing rows:", nrow(test_data), "\n")





# Q4: Select the six predictor variables
predictors <- c(
  "interest_rate",
  "credit",
  "march",
  "may",
  "previous",
  "duration"
)

# Calculate means using training data only
train_mean <- sapply(
  train_data[predictors],
  mean
)

# Calculate standard deviations using training data only
train_sd <- sapply(
  train_data[predictors],
  sd
)

# Avoid division by zero if a predictor has zero standard deviation
train_sd[is.na(train_sd) | train_sd == 0] <- 1

# Standardise training predictors
train_scaled <- as.data.frame(
  scale(
    train_data[predictors],
    center = train_mean,
    scale = train_sd
  )
)

# Standardise testing predictors using training statistics
test_scaled <- as.data.frame(
  scale(
    test_data[predictors],
    center = train_mean,
    scale = train_sd
  )
)

# Add the target variable to the scaled datasets
train_scaled$y <- train_data$y
test_scaled$y <- test_data$y

# Inspect the scaled training data
head(train_scaled)

# Inspect the scaled testing data
head(test_scaled)




# Q5: Set seed for reproducibility
set.seed(0)

# Train the Linear Support Vector Machine model
svm_model <- svm(
  y ~ .,
  data = train_scaled,
  kernel = "linear",
  cost = 1,
  scale = FALSE
)

# Display the trained SVM model
print(svm_model)

# Display model summary
summary(svm_model)




# Q6: Predict using the trained SVM model
svm_predictions <- predict(
  svm_model,
  newdata = test_scaled
)

# Display predictions
print(svm_predictions)

# Display actual values
print(test_scaled$y)

# Create confusion matrix
conf_matrix <- confusionMatrix(
  data = factor(svm_predictions, levels = c("0", "1")),
  reference = factor(test_scaled$y, levels = c("0", "1")),
  positive = "1"
)

# Display confusion matrix
print(conf_matrix)

# Extract accuracy
accuracy <- conf_matrix$overall["Accuracy"]

# Extract recall (sensitivity)
recall <- conf_matrix$byClass["Sensitivity"]

# Extract F1-score
f1 <- conf_matrix$byClass["F1"]

# Display evaluation metrics
cat("Accuracy:", accuracy, "\n")
cat("Recall:", recall, "\n")
cat("F1-score:", f1, "\n")

# Q7: Import new testing dataset
new_data <- read.csv("Bank_data_testing.csv")

# Display first six rows
head(new_data)

# Check dimensions
dim(new_data)

# Remove unnecessary X column if it exists
if ("X" %in% names(new_data)) {
  new_data$X <- NULL
}


# Convert target variable into 0 and 1
encode_y <- function(x) {

  values <- tolower(trimws(as.character(x)))

  result <- ifelse(
    values %in% c("yes", "1"), 1,
    ifelse(values %in% c("no", "0"), 0, NA)
  )

  return(factor(result, levels = c(0, 1)))
}

# Encode y if it exists in the new dataset
if ("y" %in% names(new_data)) {
  new_data$y <- encode_y(new_data$y)
}

# Check missing values
colSums(is.na(new_data))

# Remove rows with missing values if necessary
new_data <- na.omit(new_data)






# Select the six predictor variables
new_predictors <- new_data[predictors]

# Apply training mean and standard deviation
new_scaled <- as.data.frame(
  scale(
    new_predictors,
    center = train_mean,
    scale = train_sd
  )
)

# Add actual target values if available
if ("y" %in% names(new_data)) {
  new_scaled$y <- new_data$y
}

# Inspect scaled new data
head(new_scaled)


# Predict new observations
new_predictions <- predict(
  svm_model,
  newdata = new_scaled[predictors]
)

# Display predictions
print(new_predictions)



# Check that actual target values are available
if ("y" %in% names(new_scaled)) {

  # Generate confusion matrix
  new_conf_matrix <- confusionMatrix(
    data = factor(new_predictions, levels = c("0", "1")),
    reference = factor(new_scaled$y, levels = c("0", "1")),
    positive = "1"
  )

  # Display confusion matrix
  print(new_conf_matrix)

  # Calculate accuracy
  new_accuracy <- new_conf_matrix$overall["Accuracy"]

  # Calculate recall
  new_recall <- new_conf_matrix$byClass["Sensitivity"]

  # Calculate F1-score
  new_f1 <- new_conf_matrix$byClass["F1"]

  # Display results
  cat("New Data Accuracy:", new_accuracy, "\n")
  cat("New Data Recall:", new_recall, "\n")
  cat("New Data F1-score:", new_f1, "\n")

} else {

  # Actual labels are required for evaluation
  cat("The new dataset has no y column.")
  cat(" Predictions were generated, but evaluation is not possible.")
}







# Q8: Calculate accuracy using base R

# Compare actual and predicted values
correct_predictions <- sum(
  new_predictions == new_scaled$y
)

# Calculate total predictions
total_predictions <- length(new_scaled$y)

# Calculate accuracy
base_accuracy <- correct_predictions / total_predictions

# Display accuracy
cat("Accuracy without package:", base_accuracy, "\n")

# Display accuracy as percentage
cat(
  "Accuracy percentage:",
  round(base_accuracy * 100, 2),
  "%\n"
)