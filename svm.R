install.packages("e1071")
library(e1071)

# Set random seed
set.seed(123)

# Train Support Vector Machine model
svm_model <- svm(
  readmitted ~ age + gender + district +
    hospital_days + treatment_cost,
  data = train_data,
  type = "C-classification",
  kernel = "radial",
  scale = TRUE
)

# Display model
print(svm_model)

# Predict using testing data
svm_pred <- predict(
  svm_model,
  newdata = test_data
)

# Display predictions
print(svm_pred)



# Generate confusion matrix
svm_confusion <- table(
  Actual = factor(test_data$readmitted,
                  levels = c("No", "Yes")),
  Predicted = factor(svm_pred,
                     levels = c("No", "Yes"))
)

# Display confusion matrix
print(svm_confusion)

# Calculate evaluation metrics
TN <- svm_confusion["No", "No"]
FP <- svm_confusion["No", "Yes"]
FN <- svm_confusion["Yes", "No"]
TP <- svm_confusion["Yes", "Yes"]

accuracy <- (TP + TN) / sum(svm_confusion)

precision <- ifelse(TP + FP == 0, 0,
                    TP / (TP + FP))

recall <- ifelse(TP + FN == 0, 0,
                 TP / (TP + FN))

specificity <- ifelse(TN + FP == 0, 0,
                      TN / (TN + FP))

F1_score <- ifelse(precision + recall == 0, 0,
                   2 * precision * recall /
                     (precision + recall))

# Display results
svm_results <- data.frame(
  Accuracy = accuracy,
  Precision = precision,
  Recall = recall,
  Specificity = specificity,
  F1_Score = F1_score
)

print(round(svm_results, 3))


# Evaluate SVM
svm_results <- evaluate_model(
  test_data$readmitted,
  svm_pred
)

# Compare all four models
all_results <- rbind(
  Logistic_Regression = logistic_results,
  Random_Forest = rf_results,
  KNN = knn_results,
  SVM = svm_results
)

print(round(all_results, 3))
