
# STEP 1: Set random seed
set.seed(123)

# STEP 2: Identify each class
yes <- which(data$readmitted == "Yes")
no <- which(data$readmitted == "No")

# STEP 3: Select 75% from each class
train_yes <- sample(yes, round(0.75 * length(yes)))
train_no <- sample(no, round(0.75 * length(no)))

# STEP 4: Combine training rows
train_rows <- c(train_yes, train_no)

# STEP 5: Create training dataset
train_data <- data[train_rows, ]

# STEP 6: Create testing dataset
test_data <- data[-train_rows, ]

# STEP 7: Check dataset dimensions
dim(train_data)
dim(test_data)

# STEP 8: Check class distribution
table(train_data$readmitted)
table(test_data$readmitted)

# STEP 9: Check dataset structure
str(train_data)
str(test_data)
