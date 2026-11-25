library(class)

# Convert categorical variables into numerical dummy variables
x_train <- model.matrix(
  ~ age + gender + district +
    hospital_days + treatment_cost,
  data = train_data
)[, -1, drop = FALSE]

x_test <- model.matrix(
  ~ age + gender + district +
    hospital_days + treatment_cost,
  data = test_data
)[, -1, drop = FALSE]

# Calculate scaling parameters from training data
train_mean <- colMeans(x_train)
train_sd <- apply(x_train, 2, sd)

train_sd[is.na(train_sd) | train_sd == 0] <- 1

# Scale both datasets
x_train_scaled <- scale(
  x_train,
  center = train_mean,
  scale = train_sd
)

x_test_scaled <- scale(
  x_test,
  center = train_mean,
  scale = train_sd
)

# Train KNN
knn_pred <- knn(
  train = x_train_scaled,
  test = x_test_scaled,
  cl = train_data$readmitted,
  k = 3
)

print(knn_pred)