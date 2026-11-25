# Evaluation function
evaluate_model <- function(actual, predicted) {

  cm <- table(
    Actual = factor(actual, levels = c("No", "Yes")),
    Predicted = factor(predicted, levels = c("No", "Yes"))
  )

  TN <- cm["No", "No"]
  TP <- cm["Yes", "Yes"]
  FP <- cm["No", "Yes"]
  FN <- cm["Yes", "No"]

  accuracy <- (TP + TN) / sum(cm)

  precision <- ifelse(TP + FP == 0, 0,
                      TP / (TP + FP))

  recall <- ifelse(TP + FN == 0, 0,
                   TP / (TP + FN))

  F1 <- ifelse(precision + recall == 0, 0,
               2 * precision * recall /
                 (precision + recall))

  c(Accuracy = accuracy,
    Precision = precision,
    Recall = recall,
    F1_Score = F1)
}


#calculate results
logistic_results <- evaluate_model(
  test_data$readmitted, logistic_pred
)

rf_results <- evaluate_model(
  test_data$readmitted, rf_pred
)

knn_results <- evaluate_model(
  test_data$readmitted, knn_pred

  # Create a comparison table
)
results <- data.frame(
  Model = c("Logistic Regression",
            "Random Forest",
            "KNN"),

  Accuracy = c(
    logistic_results["Accuracy"],
    rf_results["Accuracy"],
    knn_results["Accuracy"]
  ),

  Precision = c(
    logistic_results["Precision"],
    rf_results["Precision"],
    knn_results["Precision"]
  ),

  Recall = c(
    logistic_results["Recall"],
    rf_results["Recall"],
    knn_results["Recall"]
  ),

  F1_Score = c(
    logistic_results["F1_Score"],
    rf_results["F1_Score"],
    knn_results["F1_Score"]
  )
)

print(results)

#Compare model accuracy visually

barplot(
  results$Accuracy * 100,
  names.arg = results$Model,
  main = "Classification Model Comparison",
  xlab = "Algorithms",
  ylab = "Accuracy (%)",
  col = c("skyblue", "lightgreen", "orange"),
  ylim = c(0, 100)
)