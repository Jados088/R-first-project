# Gender frequency
table(data$gender)

# District frequency
table(data$district)

# Readmission frequency
table(data$readmitted)

# Gender percentages
prop.table(table(data$gender)) * 100

# Gender frequency
table(data$gender)

# District frequency
table(data$district)

# Readmission frequency
table(data$readmitted)

# Gender percentages
prop.table(table(data$gender)) * 100


hist(data$age,
     main = "Distribution of Patient Ages",
     xlab = "Age",
     col = "skyblue")

boxplot(data$treatment_cost,
        main = "Treatment Cost Outliers",
        ylab = "Treatment Cost",
        col = "orange")

barplot(table(data$gender),
        main = "Patients by Gender",
        xlab = "Gender",
        ylab = "Frequency",
        col = "lightgreen")

plot(data$age, data$treatment_cost,
     main = "Age vs Treatment Cost",
     xlab = "Age",
     ylab = "Treatment Cost",
     pch = 19,
     col = "blue")

# Check whether the dataset is clean
# Check missing values
colSums(is.na(data))

# Check duplicate records
sum(duplicated(data))

# Check invalid ages
sum(data$age < 0 | data$age > 100)

# Check negative hospital days
sum(data$hospital_days < 0)

# Check negative treatment costs
sum(data$treatment_cost < 0)

# Check gender categories
table(data$gender)

# Final dataset summary
summary(data)

# View cleaned dataset
View(data)

# Export the cleaned dataset

write.csv(data,
          "cleaned_hospital_dataset.csv",
          row.names = FALSE)