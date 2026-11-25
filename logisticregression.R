logistic_model <- glm(
  readmitted ~ age + gender + district +
    hospital_days + treatment_cost,
  data = train_data,
  family = binomial
)

summary(logistic_model)

# Predict probabilities
logistic_prob <- predict(
  logistic_model,
  newdata = test_data,
  type = "response"
)

# Convert probabilities into classes
logistic_pred <- factor(
  ifelse(logistic_prob >= 0.5, "Yes", "No"),
  levels = c("No", "Yes")
)

print(logistic_pred)
