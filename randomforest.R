library(randomForest)

set.seed(123)

rf_model <- randomForest(
  readmitted ~ age + gender + district +
    hospital_days + treatment_cost,
  data = train_data,
  ntree = 500,
  importance = TRUE
)

print(rf_model)

# Predict
rf_pred <- predict(
  rf_model,
  newdata = test_data
)

print(rf_pred)

# Variable importance
importance(rf_model)
varImpPlot(rf_model)