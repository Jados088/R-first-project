Q9. Short answers (2 marks)
There are two theory questions. You can use the following answers in your assignment.

Q9(a). Why do we scale the data before using SVM?
Answer:

We scale data before using SVM because the predictor variables may have different measurement scales and ranges. Variables with larger values may dominate the distance calculations and influence the model more than variables with smaller values.

Standardisation puts the predictors on a comparable scale, improving the performance and reliability of the SVM model.

Q9(b). Why must new data be scaled using the training mean and standard deviation?
Answer:

New data must be scaled using the training mean and standard deviation to maintain consistency between the training and testing datasets.

Using new scaling values could introduce data leakage and cause the model to receive data in a different scale from the one it learned during training. Therefore, the original training mean and standard deviation must always be used