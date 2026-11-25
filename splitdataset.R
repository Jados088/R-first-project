set.seed(123)

# Select records in each class
yes <- which(data$readmitted == "Yes")
no <- which(data$readmitted == "No")

# Randomly select 75%
train_yes <- sample(yes, round(0.75 * length(yes)))
train_no <- sample(no, round(0.75 * length(no)))

# Combine training records
train_rows <- c(train_yes, train_no)

# Create training and testing sets
train_data <- data[train_rows, ]
test_data <- data[-train_rows, ]

# Check the split
nrow(train_data)
nrow(test_data)

# Check class distribution
table(train_data$readmitted)
table(test_data$readmitted)